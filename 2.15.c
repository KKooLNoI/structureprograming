#include<stdio.h>
int main(){
    double f;
    int i;
    for(i=0; i<3; i++){
        scanf("%lf",&f);
        printf("%.2f\n",5*(f-32)/9);
    }
}