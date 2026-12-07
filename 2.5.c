#include<stdio.h>
int main(){
    int num[5],i,sum=0;
    double avg;
    for(i=0;i<5;i++){
        scanf("%d",&num[i]);

        sum = sum + num[i];
    }
    avg = sum / 5.0;
    printf("%.1lf",avg);
}