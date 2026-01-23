%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int line_no;
void yyerror(const char *s);
%}

/* ---------- Tokens ---------- */

/* Marketing Keywords */
%token LEADGEN FUNNEL NURTURE AUTOMATE CAMPAIGN
%token OFFER CLIENT CONVERT OUTREACH SEGMENT
%token PIPELINE TRACK UPSELL FEEDBACK SYNC

/* Control Flow */
%token IF ELSE LOOP FOR RETURN BREAK CONTINUE

/* Data Types */
%token INT_TYPE FLOAT_TYPE STRING_TYPE BOOL_TYPE

/* Declaration & I/O */
%token LET FUNCTION PRINT INPUT

/* Boolean Literals */
%token TRUE FALSE

/* Identifiers & Literals */
%token ID INT_LIT FLOAT_LIT STRING_LIT

/* Operators */
%token ASSIGN
%token EQ NE LT GT LE GE
%token PLUS MINUS MUL DIV MOD
%token AND OR NOT
%token INCREMENT DECREMENT

/* Punctuations */
%token SEMI COMMA COLON DOT
%token LPAREN RPAREN
%token LBRACE RBRACE

/* Operator Precedence */
%left OR
%left AND
%left EQ NE
%left LT GT LE GE
%left PLUS MINUS
%left MUL DIV MOD
%right NOT
%right ASSIGN

%%

program
    : function_list
      {
        printf("Syntax analysis successful\n");
      }
    ;

function_list
    : function function_list
    | function
    ;

function
    : FUNCTION ID LPAREN param_list RPAREN block
    | FUNCTION ID LPAREN RPAREN block
    ;

param_list
    : param COMMA param_list
    | param
    ;

param
    : type ID
    ;

type
    : INT_TYPE
    | FLOAT_TYPE
    | STRING_TYPE
    | BOOL_TYPE
    ;

block
    : LBRACE stmt_list RBRACE
    | LBRACE RBRACE
    ;

stmt_list
    : stmt stmt_list
    | stmt
    ;

stmt
    : decl_stmt
    | assign_stmt
    | marketing_stmt
    | output_stmt
    | input_stmt
    | if_stmt
    | loop_stmt
    | for_stmt
    | return_stmt
    | break_stmt
    | continue_stmt
    | expr_stmt
    ;

decl_stmt
    : LET type ID SEMI
    | LET type ID ASSIGN expr SEMI
    ;

assign_stmt
    : ID ASSIGN expr SEMI
    ;

marketing_stmt
    : LEADGEN LPAREN expr_list RPAREN SEMI
    | FUNNEL ID block
    | NURTURE LPAREN expr_list RPAREN SEMI
    | AUTOMATE block
    | CAMPAIGN ID block
    | OFFER LPAREN expr_list RPAREN SEMI
    | CLIENT ID SEMI
    | CONVERT LPAREN expr RPAREN SEMI
    | OUTREACH LPAREN expr_list RPAREN SEMI
    | SEGMENT ID LPAREN expr_list RPAREN SEMI
    | PIPELINE DOT ID LPAREN expr_list RPAREN SEMI
    | TRACK LPAREN expr_list RPAREN SEMI
    | UPSELL LPAREN expr_list RPAREN SEMI
    | FEEDBACK LPAREN expr RPAREN SEMI
    | SYNC LPAREN STRING_LIT RPAREN SEMI
    ;

output_stmt
    : PRINT LPAREN expr RPAREN SEMI
    | PRINT LPAREN STRING_LIT RPAREN SEMI
    ;

input_stmt
    : INPUT LPAREN ID RPAREN SEMI
    ;

if_stmt
    : IF LPAREN condition RPAREN block
    | IF LPAREN condition RPAREN block ELSE block
    | IF LPAREN condition RPAREN block ELSE if_stmt
    ;

loop_stmt
    : LOOP LPAREN condition RPAREN block
    ;

for_stmt
    : FOR LPAREN assign_stmt condition SEMI ID INCREMENT RPAREN block
    | FOR LPAREN decl_stmt condition SEMI ID INCREMENT RPAREN block
    ;

return_stmt
    : RETURN expr SEMI
    | RETURN SEMI
    ;

break_stmt
    : BREAK SEMI
    ;

continue_stmt
    : CONTINUE SEMI
    ;

expr_stmt
    : ID INCREMENT SEMI
    | ID DECREMENT SEMI
    | expr SEMI
    ;

condition
    : expr relop expr
    | expr AND expr
    | expr OR expr
    | NOT expr
    | expr
    | TRUE
    | FALSE
    ;

relop
    : LT | GT | LE | GE | EQ | NE
    ;

expr_list
    : expr COMMA expr_list
    | expr
    | /* empty */
    ;

expr
    : expr PLUS term
    | expr MINUS term
    | term
    ;

term
    : term MUL factor
    | term DIV factor
    | term MOD factor
    | factor
    ;

factor
    : ID
    | INT_LIT
    | FLOAT_LIT
    | STRING_LIT
    | TRUE
    | FALSE
    | LPAREN expr RPAREN
    | ID LPAREN expr_list RPAREN  /* function call */
    ;

%%

void yyerror(const char *s) {
    extern char *yytext;
    printf("Syntax error at line %d near '%s'\n", line_no, yytext);
}

int main() {
    yyparse();
    return 0;
}
```

## Simple Test Program
```
function main() {
    let string campaignName <- "Summer Sale 2026";
    let int leads <- 0;
    let float conversionRate <- 0.0;
    
    print("Starting Marketing Campaign");
    print(campaignName);
    
    // Lead generation
    leadgen("email", "social", "ads");
    
    // Define a funnel
    funnel salesFunnel {
        segment qualified("age > 25", "location: US");
        nurture("email_sequence_1");
        track("funnel_stage", "engagement");
    }
    
    // Campaign definition
    campaign summerSale {
        offer("discount", "20%");
        outreach("email", "sms");
        
        if (leads > 100) {
            convert(leads);
            print("Conversion successful");
        } else {
            print("Need more leads");
        }
    }
    
    // Automation
    automate {
        track("email_opens", "click_rate");
        segment qualified("engaged: true");
        upsell("premium_plan");
    }
    
    // Pipeline operations
    pipeline.add("new_lead", "contact_info");
    pipeline.move("lead_id_123", "qualified");
    
    // Sync with external tool
    sync("salesforce");
    sync("hubspot");
    
    // Collect feedback
    feedback("customer_satisfaction");
    
    // Loop through leads
    let int i <- 0;
    loop (i < 5) {
        print("Processing lead: ");
        print(i);
        i++;
    }
    
    // Client declaration
    client premiumClient;
    
    return 0;
}

function calculateROI(int spend, int revenue) {
    let float roi <- (revenue - spend) / spend * 100.0;
    return roi;
}