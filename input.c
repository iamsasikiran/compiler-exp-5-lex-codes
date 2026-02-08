#include <stdio.h>
#define MAX 100
int add(int a,int b){
    return a+b;
}
float area(float r){
    return 3.14*r*r;
}
int main(){
    int i,n=5;
    unsigned long long fact=1;
    float r=2.5;
    double d=10.25;
    char ch='A';
    printf("Enter number");
    scanf("%d",&n);
    if(n<0){
        printf("Error");
    }
    else{
        for(i=1;i<=n;i++){
            fact=fact*i;
        }
        printf("Factorial=%llu",fact);
    }
    printf("Sum=%d",add(2,3));
    printf("Area=%f",area(r));
    return 0;
}
