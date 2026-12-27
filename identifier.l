%{
#include <stdio.h>
%}
%option noyywrap
%%
^(auto|break|case|char|const|continue|default|do|double|else|enum|extern|float|for|goto|if|inline|int|long|register|restrict|return|short|signed|sizeof|static|struct|switch|typedef|union|unsigned|void|volatile|while)$ { printf("%s : Invalid (keyword)\n", yytext); }
^[A-Za-z_][A-Za-z0-9_]*$  { printf("%s : Valid identifier\n", yytext); }
^[0-9].*$                 { printf("%s : Invalid (starts with a digit)\n", yytext); }
.+                        { printf("%s : Invalid (contains invalid symbol)\n", yytext); }
\n                        ;
%%
int main(void) { yylex(); return 0; }
