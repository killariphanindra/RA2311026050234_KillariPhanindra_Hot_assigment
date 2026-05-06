%{
#include <stdio.h>
void yyerror(char *s);
int yylex();
%}

%token NUMBER ID

%%

statement:
    ID '=' expression ';'
    ;

expression:
    NUMBER
    | expression '+' NUMBER
    ;

%%

void yyerror(char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter expression:\n");
    yyparse();
    printf("Parsing Successful\n");
    return 0;
}