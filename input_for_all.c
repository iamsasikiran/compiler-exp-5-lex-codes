#include <stdio.h>      // standard input output header

#define MAX 100         // macro definition

/* 
   This is a multi-line comment.
   It explains the purpose of the program.
   The program demonstrates factorial, sum, and area calculation.
*/

// function to add two integers
int add(int a,int b){
    return a+b;         // return sum
}

/*
   function to calculate
   area of a circle
*/
float area(float r){
    return 3.14*r*r;    // area formula
}

int main(){
    int i,n=5;          // loop variable and number
    unsigned long long fact=1;  // factorial variable
    float r=2.5;        // radius
    double d=10.25;     // double variable
    char ch='A';        // character variable

    printf("Enter number: ");   // ask user input
    scanf("%d",&n);             // read input

    if(n<0){                     // check negative
        printf("Error\n");      // error message
    }else{
        for(i=1;i<=n;i++){      // factorial loop
            fact=fact*i;        // multiply
        }
        printf("Factorial=%llu\n",fact); // print factorial
    }

    printf("Sum=%d\n",add(2,3));        // function call
    printf("Area=%f\n",area(r));        // area output

    return 0;                   // program ends
}
