%{
#include "parser.tab.h"
%}

%%
[0-9]+      { return NUMBER; }
[a-zA-Z]+   { return ID; }
[=]         { return '='; }
[+]         { return '+'; }
[-]         { return '-'; }
[*]         { return '*'; }
[/]         { return '/'; }
[;]         { return ';'; }
[ \t\n]     ;
%%

int yywrap() {
    return 1;
}