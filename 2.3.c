#include<stdio.h>
int main(){
    double a,d,r;
    scanf("%lf",&a);
    d = a * 0.05;
    r = a - d;
    printf("%.2lf",r);
}