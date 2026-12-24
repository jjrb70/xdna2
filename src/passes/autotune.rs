//! Autotuner — erweitert um Const-Fold- und Copy-Prop-Achsen.

use std::collections::HashMap;

use anyhow::Result;

use crate::codegen;
use crate::ir::Module;
use crate::target::{schedule::list_schedule, sim};

#[derive(Debug, Clone)]
pub struct TuneConfig {
    pub const_fold: bool,
    pub egraph: bool,
    pub copy_prop: bool,
    pub dce: bool,
    pub egraph_iters: u32,
}

#[derive(Debug, Clone)]
pub struct TuneResult {
    pub config: TuneConfig,
    pub cycles: u32,
    pub correctness: bool,
}

pub fn tune_function(m: &Module, func_name: &str, args: &[i64]) -> Result<Vec<TuneResult>> {
    let configs = enumerate_configs();
    let reference = crate::ir::interp::run(m, func_name, args)?;
    let mut results = Vec::new();
    for cfg in configs {
        let mut mm = m.clone();
        apply_pipeline(&mut mm, &cfg)?;
        let interp_val = crate::ir::interp::run(&mm, func_name, args)?;
        let correct = interp_val == reference;
        let f = mm.functions.iter().find(|f| f.name == func_name).unwrap();
        let (_, _) = codegen::codegen_function(f)?;
        let (mi, _) = codegen::codegen_function(f)?;
        let bundles = list_schedule(mi);
        let sr = sim::simulate(&bundles);
        results.push(TuneResult { config: cfg, cycles: sr.cycles, correctness: correct });
    }
    Ok(results)
}

fn enumerate_configs() -> Vec<TuneConfig> {
    let mut cfgs = Vec::new();
    for cf in [false, true] {
        for eg in [false, true] {
            for cp in [false, true] {
                for dce in [false, true] {
                    if !eg {
                        cfgs.push(TuneConfig { const_fold: cf, egraph: false, copy_prop: cp, dce, egraph_iters: 0 });
                    } else {
                        for it in [4u32, 8] {
                            cfgs.push(TuneConfig { const_fold: cf, egraph: true, copy_prop: cp, dce, egraph_iters: it });
                        }
                    }
                }
            }
        }
    }
    cfgs
}

fn apply_pipeline(m: &mut Module, cfg: &TuneConfig) -> Result<()> {
    crate::ir::verify::verify_module(m)?;
    use crate::passes::Pass;
    if cfg.const_fold {
        crate::passes::const_fold::ConstFold.run(m)?;
    }
    if cfg.egraph {
        let mut p = crate::passes::egraph_opt::EgraphOpt {
            max_iters: cfg.egraph_iters.max(1), max_nodes: 10_000,
        };
        p.run(m)?;
    }
    if cfg.const_fold {
        crate::passes::const_fold::ConstFold.run(m)?;
    }
    if cfg.copy_prop {
        crate::passes::copy_prop::CopyProp.run(m)?;
    }
    if cfg.dce {
        crate::passes::DeadInstrElim.run(m)?;
    }
    crate::ir::verify::verify_module(m)?;
    Ok(())
}

pub fn best(results: &[TuneResult]) -> Option<&TuneResult> {
    results.iter().filter(|r| r.correctness).min_by_key(|r| r.cycles)
}

pub fn summary(results: &[TuneResult]) -> HashMap<String, String> {
    let mut out = HashMap::new();
    out.insert("configs_tried".into(), results.len().to_string());
    out.insert("correct".into(), results.iter().filter(|r| r.correctness).count().to_string());
    if let Some(b) = best(results) {
        out.insert("best_cycles".into(), b.cycles.to_string());
        out.insert("best_config".into(), format!("{:?}", b.config));
    }
    out
}
