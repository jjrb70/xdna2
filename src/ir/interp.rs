//! IR-Interpreter mit Vektor-Intrinsic-Unterstützung (T4).
//!
//! Vektor-Calls (`vld`, `vst`, `vadd`, `vmul`, `vmac`, `vsplat`, `vsrs`,
//! `vreduce_sum`) operieren auf Side-Envs `vec_env` und `acc_env`, weil
//! der Skalar-Env nur i64 kennt. Semantik: siehe `target::vec::simulate_vec`.

use std::collections::HashMap;

use anyhow::{anyhow, Result};

use crate::ast::BinOp;
use crate::ir::{BlockId, Function, Instr, Module, Terminator, VReg};
use crate::target::vec::{Acc32x32, VecMem, LANES, V32I16};

pub fn run(m: &Module, func_name: &str, args: &[i64]) -> Result<i64> {
    let func = m.functions.iter().find(|f| f.name == func_name)
        .ok_or_else(|| anyhow!("Funktion nicht gefunden: {func_name}"))?;
    run_func(func, args)
}

pub struct VecCtx {
    pub mem: VecMem,
    pub vecs: HashMap<VReg, V32I16>,
    pub accs: HashMap<VReg, Acc32x32>,
}

impl VecCtx {
    pub fn new() -> Self { Self { mem: VecMem::new(65536), vecs: HashMap::new(), accs: HashMap::new() } }
}

pub fn run_func(f: &Function, args: &[i64]) -> Result<i64> {
    let mut ctx = VecCtx::new();
    run_func_with(f, args, &mut ctx)
}

pub fn run_func_with(f: &Function, args: &[i64], vctx: &mut VecCtx) -> Result<i64> {
    if args.len() != f.params.len() {
        return Err(anyhow!("Parameter-Zahl: erwartet {}, gegeben {}", f.params.len(), args.len()));
    }
    let mut env: HashMap<VReg, i64> = HashMap::new();
    for (p, v) in f.params.iter().zip(args) { env.insert(*p, (*v as i32) as i64); }
    let mut current = f.entry;
    let mut prev_block: Option<BlockId> = None;
    let mut steps = 0u64;
    loop {
        steps += 1;
        if steps > 1_000_000 { return Err(anyhow!("interp: max steps")); }
        let block = f.block(current);
        if !block.phis.is_empty() {
            let from = prev_block.ok_or_else(|| anyhow!("phi in entry {}", current))?;
            let news: Vec<(VReg, i64)> = block.phis.iter().map(|phi| {
                let (_, src) = phi.incoming.iter().find(|(b, _)| *b == from).expect("phi predecessor");
                (phi.dst, *env.get(src).unwrap_or(&0))
            }).collect();
            for (d, v) in news { env.insert(d, v); }
        }
        for ins in &block.instrs {
            match ins {
                Instr::Const { dst, value } => { env.insert(*dst, (*value as i32) as i64); }
                Instr::Copy { dst, src } => {
                    let v = *env.get(src).ok_or_else(|| anyhow!("undef {src}"))?;
                    env.insert(*dst, v);
                    // Auch Vektor-Werte kopieren, falls vorhanden.
                    if let Some(v) = vctx.vecs.get(src).cloned() { vctx.vecs.insert(*dst, v); }
                    if let Some(a) = vctx.accs.get(src).cloned() { vctx.accs.insert(*dst, a); }
                }
                Instr::BinOp { op, dst, a, b } => {
                    let va = *env.get(a).ok_or_else(|| anyhow!("undef {a}"))? as i32;
                    let vb = *env.get(b).ok_or_else(|| anyhow!("undef {b}"))? as i32;
                    let r = eval_binop(*op, va, vb)?;
                    env.insert(*dst, r as i64);
                }
                Instr::Call { dst, name, args } => {
                    exec_call(name, args, *dst, &mut env, vctx)?;
                }
            }
        }
        prev_block = Some(current);
        match &block.term {
            Terminator::Ret(Some(v)) => return Ok(*env.get(v).unwrap_or(&0)),
            Terminator::Ret(None) => return Ok(0),
            Terminator::Br(b) => current = *b,
            Terminator::BrIf { cond, then_b, else_b } => {
                let c = *env.get(cond).unwrap_or(&0);
                current = if c != 0 { *then_b } else { *else_b };
            }
            Terminator::Unreachable => return Err(anyhow!("unreachable")),
        }
    }
}

fn exec_call(
    name: &str, args: &[VReg], dst: Option<VReg>,
    env: &mut HashMap<VReg, i64>, vctx: &mut VecCtx,
) -> Result<()> {
    let get_scalar = |env: &HashMap<VReg, i64>, v: &VReg| -> Result<i64> {
        env.get(v).copied().ok_or_else(|| anyhow!("undef {v}"))
    };
    match name {
        "abs" => { if let Some(d) = dst { env.insert(d, (get_scalar(env, &args[0])? as i32).wrapping_abs() as i64); } }
        "min" => { if let Some(d) = dst { env.insert(d, std::cmp::min(get_scalar(env, &args[0])? as i32, get_scalar(env, &args[1])? as i32) as i64); } }
        "max" => { if let Some(d) = dst { env.insert(d, std::cmp::max(get_scalar(env, &args[0])? as i32, get_scalar(env, &args[1])? as i32) as i64); } }

        "vld" => {
            let addr = get_scalar(env, &args[0])? as usize;
            let v = vctx.mem.load_v32i16(addr);
            if let Some(d) = dst {
                vctx.vecs.insert(d, v);
                env.insert(d, 0);
            }
        }
        "vst" => {
            let v = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vst: kein Vektor {}", args[0]))?;
            let addr = get_scalar(env, &args[1])? as usize;
            vctx.mem.store_v32i16(addr, &v);
        }
        "vsplat" => {
            let s = get_scalar(env, &args[0])? as i16;
            let v = V32I16::splat(s);
            if let Some(d) = dst { vctx.vecs.insert(d, v); env.insert(d, 0); }
        }
        "vadd" => {
            let a = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vadd: kein Vektor {}", args[0]))?;
            let b = vctx.vecs.get(&args[1]).cloned().ok_or_else(|| anyhow!("vadd: kein Vektor {}", args[1]))?;
            let r = V32I16::from_fn(|i| a.0[i].wrapping_add(b.0[i]));
            if let Some(d) = dst { vctx.vecs.insert(d, r); env.insert(d, 0); }
        }
        "vsub" => {
            let a = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vsub: a"))?;
            let b = vctx.vecs.get(&args[1]).cloned().ok_or_else(|| anyhow!("vsub: b"))?;
            let r = V32I16::from_fn(|i| a.0[i].wrapping_sub(b.0[i]));
            if let Some(d) = dst { vctx.vecs.insert(d, r); env.insert(d, 0); }
        }
        "vzero" => {
            if let Some(d) = dst { vctx.vecs.insert(d, V32I16::zeros()); env.insert(d, 0); }
        }
        "vzero_acc" => {
            if let Some(d) = dst { vctx.accs.insert(d, Acc32x32::zeros()); env.insert(d, 0); }
        }
        "vbroadcast_lane" => {
            let a = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vbroadcast: a"))?;
            let k = (get_scalar(env, &args[1])? as usize) & (LANES - 1);
            let val = a.0[k];
            let r = V32I16::splat(val);
            if let Some(d) = dst { vctx.vecs.insert(d, r); env.insert(d, 0); }
        }
        // Pragma-Intrinsics für Hardware-Loops: Interp ignoriert, nur codegen
        // interpretiert sie.
        "vunroll_start" | "vunroll_end" => {
            if let Some(d) = dst { env.insert(d, 0); }
        }
        "vselect" => {
            let c = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vselect: cond"))?;
            let a = vctx.vecs.get(&args[1]).cloned().ok_or_else(|| anyhow!("vselect: a"))?;
            let b = vctx.vecs.get(&args[2]).cloned().ok_or_else(|| anyhow!("vselect: b"))?;
            let r = V32I16::from_fn(|i| if c.0[i] != 0 { a.0[i] } else { b.0[i] });
            if let Some(d) = dst { vctx.vecs.insert(d, r); env.insert(d, 0); }
        }
        "vshuffle" => {
            let s = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vshuffle: s"))?;
            let k = get_scalar(env, &args[1])? as usize & (LANES - 1);
            let r = V32I16::from_fn(|i| s.0[(i + k) % LANES]);
            if let Some(d) = dst { vctx.vecs.insert(d, r); env.insert(d, 0); }
        }
        "vmul" => {
            let a = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vmul: a"))?;
            let b = vctx.vecs.get(&args[1]).cloned().ok_or_else(|| anyhow!("vmul: b"))?;
            let mut r = Acc32x32::zeros();
            for i in 0..LANES { r.0[i] = (a.0[i] as i32).wrapping_mul(b.0[i] as i32); }
            if let Some(d) = dst { vctx.accs.insert(d, r); env.insert(d, 0); }
        }
        "vmac" => {
            let acc0 = vctx.accs.get(&args[0]).cloned().unwrap_or_else(Acc32x32::zeros);
            let a = vctx.vecs.get(&args[1]).cloned().ok_or_else(|| anyhow!("vmac: a"))?;
            let b = vctx.vecs.get(&args[2]).cloned().ok_or_else(|| anyhow!("vmac: b"))?;
            let mut r = acc0;
            for i in 0..LANES {
                let prod = (a.0[i] as i32).wrapping_mul(b.0[i] as i32);
                r.0[i] = r.0[i].wrapping_add(prod);
            }
            if let Some(d) = dst { vctx.accs.insert(d, r); env.insert(d, 0); }
        }
        "vsrs" => {
            let acc = vctx.accs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vsrs: acc"))?;
            let shift = (get_scalar(env, &args[1])? as u32) & 31;
            let r = V32I16::from_fn(|i| {
                let v = acc.0[i] >> shift;
                v.clamp(i16::MIN as i32, i16::MAX as i32) as i16
            });
            if let Some(d) = dst { vctx.vecs.insert(d, r); env.insert(d, 0); }
        }
        "vreduce_sum" => {
            let v = vctx.vecs.get(&args[0]).cloned().ok_or_else(|| anyhow!("vreduce: v"))?;
            let s: i32 = v.0.iter().map(|&x| x as i32).sum();
            if let Some(d) = dst { env.insert(d, s as i64); }
        }
        other => return Err(anyhow!("unbekanntes intrinsic: {other}")),
    }
    Ok(())
}

pub fn eval_binop(op: BinOp, va: i32, vb: i32) -> Result<i32> {
    Ok(match op {
        BinOp::Add => va.wrapping_add(vb),
        BinOp::Sub => va.wrapping_sub(vb),
        BinOp::Mul => va.wrapping_mul(vb),
        BinOp::Div => { if vb == 0 { return Err(anyhow!("div-by-zero")); } va.wrapping_div(vb) }
        BinOp::And => va & vb,
        BinOp::Or => va | vb,
        BinOp::Xor => va ^ vb,
        BinOp::Shl => va.wrapping_shl(vb as u32 & 31),
        BinOp::Shr => va.wrapping_shr(vb as u32 & 31),
        BinOp::Lt => (va < vb) as i32,
        BinOp::Le => (va <= vb) as i32,
        BinOp::Gt => (va > vb) as i32,
        BinOp::Ge => (va >= vb) as i32,
        BinOp::Eq => (va == vb) as i32,
        BinOp::Ne => (va != vb) as i32,
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{ast, ir, lexer};
    fn compile(src: &str) -> Module {
        let toks = lexer::tokenize(src).unwrap();
        let prog = ast::parse(&toks).unwrap();
        ir::lower(&prog).unwrap()
    }
    #[test]
    fn identity() { let m = compile("int32 id(int32 x) { return x; }"); assert_eq!(run(&m, "id", &[42]).unwrap(), 42); }
    #[test]
    fn if_else() {
        let m = compile("int32 pick(int32 c, int32 a, int32 b) { int32 r = 0; if (c) { r = a; } else { r = b; } return r; }");
        assert_eq!(run(&m, "pick", &[1, 10, 20]).unwrap(), 10);
        assert_eq!(run(&m, "pick", &[0, 10, 20]).unwrap(), 20);
    }
    #[test]
    fn while_loop() {
        let m = compile("int32 sum_to(int32 n) { int32 s = 0; while (n) { s = s + n; n = n - 1; } return s; }");
        assert_eq!(run(&m, "sum_to", &[5]).unwrap(), 15);
    }
    #[test]
    fn vec_add_via_calls() {
        let src = "int32 f(int32 n) { \
            int32 one = vsplat(1); \
            int32 three = vsplat(3); \
            int32 sum = vadd(one, three); \
            int32 r = vreduce_sum(sum); \
            return r; \
        }";
        let m = compile(src);
        // (1+3) * 32 Lanes = 128
        assert_eq!(run(&m, "f", &[0]).unwrap(), 128);
    }
    #[test]
    fn vec_dot_via_calls() {
        let src = "int32 f() { \
            int32 a = vsplat(2); \
            int32 b = vsplat(5); \
            int32 acc = vmac(a, a, b); \
            int32 r = vsrs(acc, 0); \
            int32 sum = vreduce_sum(r); \
            return sum; \
        }";
        let m = compile(src);
        // acc[i] = 0 + 2*5 = 10;  srs(10, 0) = 10; sum = 10*32 = 320
        assert_eq!(run(&m, "f", &[]).unwrap(), 320);
    }
}
