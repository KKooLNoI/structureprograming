#include<stdio.h>
int main(){
    double x,rad;
    double sinx,cosx;
    double s,c;
    double term;
    int i;

    scanf("%lf",&x);

    rad = x * 3.14 / 180;

    sinx = 0;
    cosx = 0;

    s = rad;
    c = 1;

    for(i=0;i<10;i++){
        sinx = sinx + s;
        cosx = cosx + c;

        s = s * (-rad*rad) / ((2*i+2)*(2*i+3));
        c = c * (-rad*rad) / ((2*i+1)*(2*i+2));
    }

    printf("%.4lf\n",sinx);
    printf("%.4lf",cosx);

    return 0;
}

