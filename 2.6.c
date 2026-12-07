#include<stdio.h>
int main(){
    double a,b,c;
    double sum;
    
    scanf("%lf %lf %lf",&a,&b,&c);
    sum = (a*a)+(b*b)+(c*c);

    printf("%.2lf", sum);
    
}