%{
#include<stdio.h>
int kw_count=0;
%}

%%
return|goto|if|else|switch|case
|default|for|while|do|continue|break
|int|char|float|double|void|short
|long|signed|unsigned|static|extern|register
|auto|const|volatile|struct|union|enum
|typedef|sizeof
{
    kw_count++;
}
.|\n ;
%%

int main(){
    yylex();
    printf("Number of C keywords = %d\n",kw_count);
    return 0;
}

int yywrap(){
    return 1;
}

