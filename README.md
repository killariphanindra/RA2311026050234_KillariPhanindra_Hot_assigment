# Compiler Design DSL

## Project Description
Mini compiler using Flex and Bison.

## Tools Used
- Flex
- Bison
- GCC
- VS Code
- MSYS2

## Steps to Run

1. flex lexer.l
2. bison -d parser.y
3. gcc lex.yy.c parser.tab.c -o compiler
4. ./compiler

## Sample Input

a = 5 + 3;

## Output

Parsing Successful

## Team Details

Name: Killariphanindra
RegNo: RA2311026050234