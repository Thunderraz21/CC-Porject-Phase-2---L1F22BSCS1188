%{
#include "parser.tab.h"
#include <stdio.h>

int line_no = 1;
%}

%option noyywrap

%%

\n                  { line_no++; } /* ---------- Line & Whitespace ---------- */
[ \t\r]+            ;

"leadgen"           { return LEADGEN; } /* ---------- Marketing Keywords ---------- */
"funnel"            { return FUNNEL; }
"nurture"           { return NURTURE; }
"automate"          { return AUTOMATE; }
"campaign"          { return CAMPAIGN; }
"offer"             { return OFFER; }
"client"            { return CLIENT; }
"convert"           { return CONVERT; }
"outreach"          { return OUTREACH; }
"segment"           { return SEGMENT; }
"pipeline"          { return PIPELINE; }
"track"             { return TRACK; }
"upsell"            { return UPSELL; }
"feedback"          { return FEEDBACK; }
"sync"              { return SYNC; }

"if"                { return IF; } /* ---------- Control Flow ---------- */
"else"              { return ELSE; }
"loop"              { return LOOP; }
"for"               { return FOR; }
"return"            { return RETURN; }
"break"             { return BREAK; }
"continue"          { return CONTINUE; }

"int"               { return INT_TYPE; } /* ---------- Data Types ---------- */
"float"             { return FLOAT_TYPE; }
"string"            { return STRING_TYPE; }
"bool"              { return BOOL_TYPE; }

"let"               { return LET; } /* ---------- Declaration ---------- */
"function"          { return FUNCTION; }
"print"             { return PRINT; }
"input"             { return INPUT; }

"true"              { return TRUE; } /* ---------- Boolean Literals ---------- */
"false"             { return FALSE; }

[a-zA-Z_][a-zA-Z0-9_]*   { return ID; } /* ---------- Identifiers ---------- */

[+-]?[0-9]+              { return INT_LIT; } /* ---------- Numbers ---------- */
[+-]?[0-9]+"."[0-9]+     { return FLOAT_LIT; }

\"[^"\n]*\"              { return STRING_LIT; } /* ---------- Strings ---------- */

"<-"                { return ASSIGN; } /* ---------- Operators ---------- */
"=="                { return EQ; }
"!="                { return NE; }
"<="                { return LE; }
">="                { return GE; }
"<"                 { return LT; }
">"                 { return GT; }
"+"                 { return PLUS; }
"-"                 { return MINUS; }
"*"                 { return MUL; }
"/"                 { return DIV; }
"%"                 { return MOD; }
"&&"                { return AND; }
"||"                { return OR; }
"!"                 { return NOT; }
"++"                { return INCREMENT; }
"--"                { return DECREMENT; }

";"                 { return SEMI; } /* ---------- Punctuations ---------- */
","                 { return COMMA; }
"("                 { return LPAREN; }
")"                 { return RPAREN; }
"{"                 { return LBRACE; }
"}"                 { return RBRACE; }
":"                 { return COLON; }
"."                 { return DOT; }

"//".*              ; /* Single-line comments */

. {
    printf("Lexical Error at line %d: %s\n", line_no, yytext);
}

%%