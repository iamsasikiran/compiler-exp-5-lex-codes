%{
#include<stdio.h>
#include<string.h>

#define MAX 100

int kw=0,id=0,con=0,op=0;
char symtab[MAX][50];
int symcount=0;

char *keywords[]={
    "int","float","char","double","if","else","while","for",
    "return","void","break","continue","switch","case","default",
    "unsigned","long","short","signed"
};

int isKeyword(char *w){
    int n=sizeof(keywords)/sizeof(keywords[0]);
    for(int i=0;i<n;i++)
        if(strcmp(w,keywords[i])==0)
            return 1;
    return 0;
}

void addSymbol(char *w){
    if(symcount>=MAX)
        return;
    for(int i=0;i<symcount;i++)
        if(strcmp(symtab[i],w)==0)
            return;
    strcpy(symtab[symcount++],w);
}
%}

%option noyywrap

%%
^[ \t]*#.*                    ;
"//".*                        ;
"/*"(.|\n)*?"*/"              ;

\"([^\\\"]|\\.)*\" {
    printf("Constant:%s\n",yytext);
    con++;
}

\'([^\\\']|\\.)\' {
    printf("Constant:%s\n",yytext);
    con++;
}

[0-9]+(\.[0-9]+)? {
    printf("Constant:%s\n",yytext);
    con++;
}

"++"|"--"|"=="|"!="|"<="|">="|"&&"|"||"|"+="|"-="|"*="|"/="|
"+"|"-"|"*"|"/"|"%"|"="|"<"|">"|"!"|"&"|"|" {
    printf("Operator:%s\n",yytext);
    op++;
}

[a-zA-Z_][a-zA-Z0-9_]* {
    if(isKeyword(yytext)){
        printf("Keyword:%s\n",yytext);
        kw++;
    }else{
        printf("Identifier:%s\n",yytext);
        id++;
        addSymbol(yytext);
    }
}

[ \t\n]+                     ;
.                             ;
%%

int main(){
    yylex();

    printf("\nKeywords=%d\n",kw);
    printf("Identifiers=%d\n",id);
    printf("Constants=%d\n",con);
    printf("Operators=%d\n",op);

    printf("\nSymbolTable\n");
    for(int i=0;i<symcount;i++)
        printf("%d:%s\n",i+1,symtab[i]);

    return 0;
}
