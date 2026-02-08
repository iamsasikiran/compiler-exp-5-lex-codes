%{
#include<stdio.h>
%}

%%
[a-zA-Z_][a-zA-Z0-9_]*      {printf("Identifier : %s\n",yytext);}

[0-9]+"."[0-9]+            {printf("Real Number : %s\n",yytext);}
[0-9]+                     {printf("Integer Number : %s\n",yytext);}

"+"|"-"|"*"|"/"|"%"|"^"    {printf("Operator : %s\n",yytext);}

"("|")"|"{"|"}"|";"|","    {printf("Separator : %s\n",yytext);}

[ \t\n]+                   ;

.                           ;
%%

int main(){
    yylex();
    return 0;
}

int yywrap(){
    return 1;
}

