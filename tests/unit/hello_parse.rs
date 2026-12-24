use aiec::{ast, lexer};

#[test]
fn hello_parse_adds_two_numbers() {
    let src = "int32 add(int32 a, int32 b) { return a + b; }";
    let toks = lexer::tokenize(src).unwrap();
    let prog = ast::parse(&toks).unwrap();
    assert_eq!(prog.funcs.len(), 1);
    assert_eq!(prog.funcs[0].name, "add");
}
