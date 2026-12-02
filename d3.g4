grammar d1;

start : (line)+ EOF;

line : assign | ifStatement | comment | whileLoop | forLoop| NEWLINE ;

assign : VARIABLE ASSIGN_OP expression ;

expression : array 
            | data OPERATOR expression
            | data ;

array : '[' (data',')* data ']' ;
data : BOOLEAN | VARIABLE | STRING | INTEGER | FLOAT  ;


ifStatement : 'if' condition ':' NEWLINE (INDENT line (NEWLINE? | EOF))+ 
    ('elif' condition ':' NEWLINE (INDENT line (NEWLINE? | EOF))+)*
    ('else' ':' NEWLINE (INDENT line (NEWLINE? | EOF))+)?;

condition : BOOLEAN |(data 
        ((CONDITIONAL_OP | LOGIC) data)* | ('('(LOGIC data)*')') | LOGIC)*;

whileLoop : 'while' condition ':' NEWLINE (INDENT line NEWLINE)+;

forLoop : 'for' VARIABLE 'in' array ':';

comment : '#' .*? NEWLINE | '\'\'\'' .*? '\'\'\'';

ASSIGN_OP : '=' 
        | '+=' 
        | '-=' 
        | '*=' 
        | '/=' ;
        
OPERATOR :    '+'
            | '-'
            | '/'
            | '*'
            | '%';
            
CONDITIONAL_OP : '>'
                | '>='
                | '<'
                | '<='
                | '=='
                | '!=';
LOGIC : 'and' | 'or' | 'not';

BOOLEAN : 'True' | 'False' ;
VARIABLE : [a-zA-Z_]+[a-zA-Z0-9_]* ;

STRING : '"'.*?'"' | '\'' .*? '\'';
INTEGER : '-'?[0-9]+;
FLOAT : '-'?[0-9]+ '.' [0-9]+ ;

NEWLINE : ('\r'? '\n')+ ;
INDENT : '\t' | '   ' ;
WS : [ \t]+ -> skip ;
