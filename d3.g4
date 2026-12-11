grammar d3;

start : (line)+ EOF;

line : assign | ifStatement | whileLoop | forLoop| NEWLINE ;

assign : VARIABLE ASSIGN_OP (array | expression) ;

expression :  data | data OPERATOR expression
            | '(' expression ')' ;

array : '[' (data',')* data ']' ;
data : BOOLEAN | VARIABLE | STRING | INTEGER | FLOAT  ;

block : NEWLINE (INDENT+ line NEWLINE?)+ ;

ifStatement : 'if' condition ':' block 
    (INDENT* 'elif' condition ':' block)*
    (INDENT* 'else' ':' block)? ;
    

whileLoop : 'while' condition ':' block ;

forLoop : 'for' VARIABLE 'in' (array | VARIABLE | 'range' '(' data (',' data)* ')') ':' block ;
    
condition :  BOOLEAN | data
        | '(' condition ')'
        | 'not' condition
        | expression CONDITIONAL_OP expression
        | condition LOGIC condition;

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
LOGIC : 'and' | 'or';

BOOLEAN : 'True' | 'False' ;
VARIABLE : [a-zA-Z_]+[a-zA-Z0-9_]* ;

COMMENT : '#' ~[\r\n]* -> skip ;
MULTI_COMMENT : ('\'\'\'' .*? '\'\'\'' | '"""' .*? '"""') -> skip ; 

STRING : '"'.*?'"' | '\'' .*? '\'';
INTEGER : '-'?[0-9]+;
FLOAT : '-'?[0-9]+ '.' [0-9]+ ;

NEWLINE : ('\r'? '\n')+ ;
INDENT : '\t' | '   ' ;
WS : ' ' -> skip ;
