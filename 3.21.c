
#include<stdio.h>

int main(){
    int A,B,M,N;
    int day1,day2;

    scanf("%d %d",&A,&B);
    scanf("%d %d",&M,&N);

    if((M > 0 && A == 0) || (N > 0 && B == 0)){
        printf("Unable to finish order");
    }
    else{
        day1 = 0;
        day2 = 0;

        if(M > 0){
            day1 = (M + (6*A) - 1) / (6*A);
        }

        if(N > 0){
            day2 = (N + (10*B) - 1) / (10*B);
        }

        if(day1 > day2){
            printf("%d",day1);
        }
        else{
            printf("%d",day2);
        }
    }

    return 0;
}

