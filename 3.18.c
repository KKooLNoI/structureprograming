#include<stdio.h>
int main(){
    double a,b,c;
    double x;
	int i;
    scanf("%lf %lf",&a,&b);

    x = a*a + b*b;

    c = x;

    for(i=0;i<100;i++){
        c = (c + x/c) / 2;
    }

    printf("%.6lf",c);

    return 0;
}

