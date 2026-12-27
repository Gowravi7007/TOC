%{
#include <stdio.h>
#include <stdlib.h>
%}
%option noyywrap
%%
^[0-9]{2}"/"[0-9]{2}"/"[0-9]{4}$ {
    int d = atoi(yytext), m = atoi(yytext + 3), y = atoi(yytext + 6);
    int days[] = {31,28,31,30,31,30,31,31,30,31,30,31};
    if ((y % 4 == 0 && y % 100 != 0) || y % 400 == 0) days[1] = 29;
    int ok = y >= 1 && m >= 1 && m <= 12 && d >= 1 && d <= days[m-1];
    printf("%s : %s date\n", yytext, ok ? "Valid" : "Invalid");
}
.+      { printf("%s : Invalid format\n", yytext); }
\n      ;
%%
int main(void) { yylex(); return 0; }
