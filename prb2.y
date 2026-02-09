%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int tempCount = 0;

char* newTemp() {
    char buf[10];
    sprintf(buf, "t%d", ++tempCount);
    return strdup(buf);
}

int yylex();
void yyerror(const char *s) {}
%}

%union {
    char* str;
}

%token <str> ID NUM
%token NEWLINE
%token SQRT POW LOG EXP SIN COS TAN ABS

%type <str> expr term factor func

%%

program:
      program statement
    | statement
    ;

statement:
      ID '=' expr NEWLINE
        {
            printf("%s = %s\n", $1, $3);
        }
    ;

expr:
      expr '+' term
        {
            char* t = newTemp();
            printf("%s = %s + %s\n", t, $1, $3);
            $$ = t;
        }
    | expr '-' term
        {
            char* t = newTemp();
            printf("%s = %s - %s\n", t, $1, $3);
            $$ = t;
        }
    | term { $$ = $1; }
    ;

term:
      term '*' factor
        {
            char* t = newTemp();
            printf("%s = %s * %s\n", t, $1, $3);
            $$ = t;
        }
    | term '/' factor
        {
            char* t = newTemp();
            printf("%s = %s / %s\n", t, $1, $3);
            $$ = t;
        }
    | factor { $$ = $1; }
    ;

factor:
      '-' factor
        {
            char* t = newTemp();
            printf("%s = - %s\n", t, $2);
            $$ = t;
        }
    | func { $$ = $1; }
    | '(' expr ')' { $$ = $2; }
    | ID { $$ = $1; }
    | NUM { $$ = $1; }
    ;

func:
      SQRT '(' expr ')'
        {
            char* t = newTemp();
            printf("%s = sqrt ( %s )\n", t, $3);
            $$ = t;
        }
    | POW '(' expr ',' expr ')'
        {
            char* t = newTemp();
            printf("%s = pow ( %s , %s )\n", t, $3, $5);
            $$ = t;
        }
    | LOG '(' expr ')'
        {
            char* t = newTemp();
            printf("%s = log ( %s )\n", t, $3);
            $$ = t;
        }
    | EXP '(' expr ')'
        {
            char* t = newTemp();
            printf("%s = exp ( %s )\n", t, $3);
            $$ = t;
        }
    | SIN '(' expr ')'
        {
            char* t = newTemp();
            printf("%s = sin ( %s )\n", t, $3);
            $$ = t;
        }
    | COS '(' expr ')'
        {
            char* t = newTemp();
            printf("%s = cos ( %s )\n", t, $3);
            $$ = t;
        }
    | TAN '(' expr ')'
        {
            char* t = newTemp();
            printf("%s = tan ( %s )\n", t, $3);
            $$ = t;
        }
    | ABS '(' expr ')'
        {
            char* t = newTemp();
            printf("%s = abs ( %s )\n", t, $3);
            $$ = t;
        }
    ;

%%

int main() {
    yyparse();
    return 0;
}
