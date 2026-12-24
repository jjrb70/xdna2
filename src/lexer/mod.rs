//! Lexer — gemäß 01-source-semantics.md §1.1.
//!
//! Stage T0: minimaler Token-Scanner für numerische Literale, Identifier,
//! bekannte Keywords und einstellige Symbole. Erweiterung nach Bedarf.

use anyhow::{anyhow, Result};

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Token {
    // Literale
    Int(i64),
    Ident(String),

    // Keywords
    If,
    Else,
    While,
    For,
    Return,

    // Primitive Typen (reduziertes Set)
    TyI8,
    TyI16,
    TyI32,
    TyV16I16,
    TyV32I16,
    TyV32I32,

    // Symbole
    LParen,
    RParen,
    LBrace,
    RBrace,
    LBracket,
    RBracket,
    Semi,
    Comma,
    Assign,
    Plus,
    Minus,
    Star,
    Slash,
    Percent,
    Amp,
    Pipe,
    Caret,
    Tilde,
    Lt,
    Gt,
    Eq,
    Ne,
    Le,
    Ge,

    // Pragmas (als einzelne Token behandelt)
    PragmaPipelining,
    PragmaUnroll(u32),

    // Dateiende
    Eof,
}

/// Einfacher Tokenizer. Kein Lookahead-Optimum, aber korrekt für T0.
pub fn tokenize(src: &str) -> Result<Vec<Token>> {
    let mut out = Vec::new();
    let bytes = src.as_bytes();
    let mut i = 0usize;

    while i < bytes.len() {
        let c = bytes[i] as char;

        // Whitespace
        if c.is_ascii_whitespace() {
            i += 1;
            continue;
        }

        // Kommentare
        if c == '/' && i + 1 < bytes.len() && bytes[i + 1] == b'/' {
            while i < bytes.len() && bytes[i] != b'\n' {
                i += 1;
            }
            continue;
        }
        if c == '/' && i + 1 < bytes.len() && bytes[i + 1] == b'*' {
            i += 2;
            while i + 1 < bytes.len() && !(bytes[i] == b'*' && bytes[i + 1] == b'/') {
                i += 1;
            }
            i = (i + 2).min(bytes.len());
            continue;
        }

        // Int-Literal
        if c.is_ascii_digit() {
            let start = i;
            while i < bytes.len() && (bytes[i] as char).is_ascii_digit() {
                i += 1;
            }
            let n: i64 = src[start..i].parse()?;
            out.push(Token::Int(n));
            continue;
        }

        // Identifier / Keyword
        if c.is_ascii_alphabetic() || c == '_' {
            let start = i;
            while i < bytes.len() && {
                let b = bytes[i] as char;
                b.is_ascii_alphanumeric() || b == '_'
            } {
                i += 1;
            }
            let word = &src[start..i];
            out.push(match word {
                "if" => Token::If,
                "else" => Token::Else,
                "while" => Token::While,
                "for" => Token::For,
                "return" => Token::Return,
                "int8" => Token::TyI8,
                "int16" => Token::TyI16,
                "int32" => Token::TyI32,
                "v16int16" => Token::TyV16I16,
                "v32int16" => Token::TyV32I16,
                "v32int32" => Token::TyV32I32,
                "chess_prepare_for_pipelining" => Token::PragmaPipelining,
                _ => Token::Ident(word.to_string()),
            });
            continue;
        }

        // Zwei- und einstellige Symbole
        let two = if i + 1 < bytes.len() { &src[i..i + 2] } else { "" };
        let t = match two {
            "==" => Some((Token::Eq, 2)),
            "!=" => Some((Token::Ne, 2)),
            "<=" => Some((Token::Le, 2)),
            ">=" => Some((Token::Ge, 2)),
            _ => None,
        };
        if let Some((tok, n)) = t {
            out.push(tok);
            i += n;
            continue;
        }

        let tok = match c {
            '(' => Token::LParen,
            ')' => Token::RParen,
            '{' => Token::LBrace,
            '}' => Token::RBrace,
            '[' => Token::LBracket,
            ']' => Token::RBracket,
            ';' => Token::Semi,
            ',' => Token::Comma,
            '=' => Token::Assign,
            '+' => Token::Plus,
            '-' => Token::Minus,
            '*' => Token::Star,
            '/' => Token::Slash,
            '%' => Token::Percent,
            '&' => Token::Amp,
            '|' => Token::Pipe,
            '^' => Token::Caret,
            '~' => Token::Tilde,
            '<' => Token::Lt,
            '>' => Token::Gt,
            other => return Err(anyhow!("unerwartetes Zeichen: {other:?} at offset {i}")),
        };
        out.push(tok);
        i += 1;
    }

    out.push(Token::Eof);
    Ok(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn tokenize_minimal() {
        let toks = tokenize("int32 x = 42;").unwrap();
        assert_eq!(
            toks,
            vec![
                Token::TyI32,
                Token::Ident("x".to_string()),
                Token::Assign,
                Token::Int(42),
                Token::Semi,
                Token::Eof,
            ]
        );
    }

    #[test]
    fn tokenize_keywords_and_ops() {
        let toks = tokenize("if (a <= b) return a; else return b;").unwrap();
        assert!(toks.contains(&Token::If));
        assert!(toks.contains(&Token::Le));
        assert!(toks.contains(&Token::Else));
    }
}
