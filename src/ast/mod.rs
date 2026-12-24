//! AST + Parser — Skelett.
//!
//! T0: parse nur Funktions-Definitionen mit Expression-Statements und
//! einfachen Kontrollfluss-Strukturen, gemäß 01-source-semantics.md §1.1.
//! Volle Grammatik kommt in T1.

use anyhow::{anyhow, Result};

use crate::lexer::Token;

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Type {
    I8,
    I16,
    I32,
    V16I16,
    V32I16,
    V32I32,
}

#[derive(Debug, Clone)]
pub enum Expr {
    Int(i64),
    Var(String),
    BinOp {
        op: BinOp,
        lhs: Box<Expr>,
        rhs: Box<Expr>,
    },
    Call {
        name: String,
        args: Vec<Expr>,
    },
}

#[derive(Debug, Copy, Clone, PartialEq, Eq, Hash)]
pub enum BinOp {
    Add,
    Sub,
    Mul,
    Div,
    And,
    Or,
    Xor,
    Shl,
    Shr,
    Lt,
    Le,
    Gt,
    Ge,
    Eq,
    Ne,
}

#[derive(Debug, Clone)]
pub enum Stmt {
    Decl { ty: Type, name: String, init: Option<Expr> },
    Assign { name: String, value: Expr },
    Return(Expr),
    Block(Vec<Stmt>),
    If { cond: Expr, then: Vec<Stmt>, els: Vec<Stmt> },
    While { cond: Expr, body: Vec<Stmt> },
}

#[derive(Debug, Clone)]
pub struct Param {
    pub ty: Type,
    pub name: String,
}

#[derive(Debug, Clone)]
pub struct Func {
    pub ret_ty: Type,
    pub name: String,
    pub params: Vec<Param>,
    pub body: Vec<Stmt>,
}

#[derive(Debug, Clone)]
pub struct Program {
    pub funcs: Vec<Func>,
}

pub fn parse(tokens: &[Token]) -> Result<Program> {
    let mut p = Parser { toks: tokens, i: 0 };
    let mut funcs = Vec::new();
    while !p.at_eof() {
        funcs.push(p.parse_func()?);
    }
    Ok(Program { funcs })
}

struct Parser<'a> {
    toks: &'a [Token],
    i: usize,
}

impl<'a> Parser<'a> {
    fn peek(&self) -> &Token { &self.toks[self.i] }
    fn bump(&mut self) -> &Token { let t = &self.toks[self.i]; self.i += 1; t }
    fn at_eof(&self) -> bool { matches!(self.peek(), Token::Eof) }

    fn expect(&mut self, want: Token) -> Result<()> {
        if self.peek() == &want { self.bump(); Ok(()) }
        else { Err(anyhow!("erwartet {want:?}, gefunden {:?}", self.peek())) }
    }

    fn parse_type(&mut self) -> Result<Type> {
        Ok(match self.bump() {
            Token::TyI8 => Type::I8,
            Token::TyI16 => Type::I16,
            Token::TyI32 => Type::I32,
            Token::TyV16I16 => Type::V16I16,
            Token::TyV32I16 => Type::V32I16,
            Token::TyV32I32 => Type::V32I32,
            other => return Err(anyhow!("Typ erwartet, gefunden {other:?}")),
        })
    }

    fn parse_ident(&mut self) -> Result<String> {
        if let Token::Ident(s) = self.peek().clone() {
            self.bump();
            Ok(s)
        } else {
            Err(anyhow!("Identifier erwartet, gefunden {:?}", self.peek()))
        }
    }

    fn parse_func(&mut self) -> Result<Func> {
        let ret_ty = self.parse_type()?;
        let name = self.parse_ident()?;
        self.expect(Token::LParen)?;
        let mut params = Vec::new();
        while !matches!(self.peek(), Token::RParen) {
            let ty = self.parse_type()?;
            let name = self.parse_ident()?;
            params.push(Param { ty, name });
            if matches!(self.peek(), Token::Comma) { self.bump(); }
        }
        self.expect(Token::RParen)?;
        let body = self.parse_block()?;
        Ok(Func { ret_ty, name, params, body })
    }

    fn parse_block(&mut self) -> Result<Vec<Stmt>> {
        self.expect(Token::LBrace)?;
        let mut stmts = Vec::new();
        while !matches!(self.peek(), Token::RBrace) {
            stmts.push(self.parse_stmt()?);
        }
        self.expect(Token::RBrace)?;
        Ok(stmts)
    }

    fn parse_stmt(&mut self) -> Result<Stmt> {
        match self.peek() {
            Token::Return => {
                self.bump();
                let e = self.parse_expr()?;
                self.expect(Token::Semi)?;
                Ok(Stmt::Return(e))
            }
            Token::If => {
                self.bump();
                self.expect(Token::LParen)?;
                let cond = self.parse_expr()?;
                self.expect(Token::RParen)?;
                let then = self.parse_block()?;
                let els = if matches!(self.peek(), Token::Else) {
                    self.bump();
                    self.parse_block()?
                } else { Vec::new() };
                Ok(Stmt::If { cond, then, els })
            }
            Token::While => {
                self.bump();
                self.expect(Token::LParen)?;
                let cond = self.parse_expr()?;
                self.expect(Token::RParen)?;
                let body = self.parse_block()?;
                Ok(Stmt::While { cond, body })
            }
            Token::TyI8 | Token::TyI16 | Token::TyI32
                | Token::TyV16I16 | Token::TyV32I16 | Token::TyV32I32 => {
                let ty = self.parse_type()?;
                let name = self.parse_ident()?;
                let init = if matches!(self.peek(), Token::Assign) {
                    self.bump();
                    Some(self.parse_expr()?)
                } else { None };
                self.expect(Token::Semi)?;
                Ok(Stmt::Decl { ty, name, init })
            }
            Token::Ident(_) => {
                let name = self.parse_ident()?;
                self.expect(Token::Assign)?;
                let value = self.parse_expr()?;
                self.expect(Token::Semi)?;
                Ok(Stmt::Assign { name, value })
            }
            other => Err(anyhow!("Stmt-Start erwartet, gefunden {other:?}")),
        }
    }

    /// Minimal-Expression: Int, Var, Call, Left-assoc Add/Mul.
    fn parse_expr(&mut self) -> Result<Expr> {
        self.parse_add()
    }

    fn parse_add(&mut self) -> Result<Expr> {
        let mut lhs = self.parse_mul()?;
        loop {
            let op = match self.peek() {
                Token::Plus => BinOp::Add,
                Token::Minus => BinOp::Sub,
                _ => return Ok(lhs),
            };
            self.bump();
            let rhs = self.parse_mul()?;
            lhs = Expr::BinOp { op, lhs: Box::new(lhs), rhs: Box::new(rhs) };
        }
    }

    fn parse_mul(&mut self) -> Result<Expr> {
        let mut lhs = self.parse_atom()?;
        loop {
            let op = match self.peek() {
                Token::Star => BinOp::Mul,
                Token::Slash => BinOp::Div,
                _ => return Ok(lhs),
            };
            self.bump();
            let rhs = self.parse_atom()?;
            lhs = Expr::BinOp { op, lhs: Box::new(lhs), rhs: Box::new(rhs) };
        }
    }

    fn parse_atom(&mut self) -> Result<Expr> {
        match self.peek().clone() {
            Token::Int(n) => { self.bump(); Ok(Expr::Int(n)) }
            Token::Ident(name) => {
                self.bump();
                if matches!(self.peek(), Token::LParen) {
                    self.bump();
                    let mut args = Vec::new();
                    while !matches!(self.peek(), Token::RParen) {
                        args.push(self.parse_expr()?);
                        if matches!(self.peek(), Token::Comma) { self.bump(); }
                    }
                    self.expect(Token::RParen)?;
                    Ok(Expr::Call { name, args })
                } else {
                    Ok(Expr::Var(name))
                }
            }
            Token::LParen => {
                self.bump();
                let e = self.parse_expr()?;
                self.expect(Token::RParen)?;
                Ok(e)
            }
            other => Err(anyhow!("Atom erwartet, gefunden {other:?}")),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::lexer::tokenize;

    #[test]
    fn parse_hello() {
        let src = "int32 add(int32 a, int32 b) { return a + b; }";
        let toks = tokenize(src).unwrap();
        let prog = parse(&toks).unwrap();
        assert_eq!(prog.funcs.len(), 1);
        assert_eq!(prog.funcs[0].name, "add");
        assert_eq!(prog.funcs[0].params.len(), 2);
    }
}
