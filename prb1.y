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

void emit(char* s) {
    printf("%s\n", s);
}

int yylex();
void yyerror(const char *s) {}
%}

%union {
    char* str;
}

%token <str> ID NUM
%token NEWLINE
%token AND OR NOT
%token ADD_ASSIGN SUB_ASSIGN MUL_ASSIGN DIV_ASSIGN MOD_ASSIGN POW_ASSIGN
%token GT LT
%token POW IDIV

%type <str> expr term factor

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
    | ID ADD_ASSIGN expr NEWLINE
        {
            char* t = newTemp();
            printf("%s = %s + %s\n", t, $1, $3);
            printf("%s = %s\n", $1, t);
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
    | expr OR term
        {
            char* t = newTemp();
            printf("%s = %s || %s\n", t, $1, $3);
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
    | term IDIV factor
        {
            char* t = newTemp();
            printf("%s = %s // %s\n", t, $1, $3);
            $$ = t;
        }
    | factor { $$ = $1; }
    ;

factor:
      NOT factor
        {
            char* t = newTemp();
            printf("%s = ! %s\n", t, $2);
            $$ = t;
        }
    | '(' expr ')' { $$ = $2; }
    | ID { $$ = $1; }
    | NUM { $$ = $1; }
    ;

%%

int main() {
    yyparse();
    return 0;
}
