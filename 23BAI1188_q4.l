%{
#include<stdio.h>
%}

%%
"//".*                 ;        /* remove single-line comments */

"/*"([^*]|\*+[^*/])*\*+"/"   ;  /* remove multi-line comments */

.|\n                   {printf("%s",yytext);}
%%

int main(){
    yylex();
    return 0;
}

int yywrap(){
    return 1;
}

