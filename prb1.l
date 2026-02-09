%{
#include "task1.tab.h"
#include <string.h>
%}

%%

[ \t]+          ;
"\n"            return NEWLINE;

"&&"            return AND;
"||"            return OR;
"!"             return NOT;

"+="            return ADD_ASSIGN;
"-="            return SUB_ASSIGN;
"*="            return MUL_ASSIGN;
"/="            return DIV_ASSIGN;
"%="            return MOD_ASSIGN;
"**="           return POW_ASSIGN;

"=="            return EQ;
">"             return GT;
"<"             return LT;

"//"            return IDIV;
"**"            return POW;

"+"             return '+';
"-"             return '-';
"*"             return '*';
"/"             return '/';
"%"             return '%';
"="             return '=';

"("             return '(';
")"             return ')';

[0-9]+          { yylval.str = strdup(yytext); return NUM; }
[a-zA-Z][a-zA-Z0-9]* { yylval.str = strdup(yytext); return ID; }

.               ;

%%

int yywrap() { return 1; }
