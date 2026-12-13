#include<stdio.h>
int main(){
    int num[3],temp,i;
    char order[4];

    scanf("%d %d %d",&num[0],&num[1],&num[2]);
    scanf("%s",order);

    if(num[0] > num[1]){
        temp = num[0];
        num[0] = num[1];
        num[1] = temp;
    }

    if(num[0] > num[2]){
        temp = num[0];
        num[2] = temp;
    }

    if(num[1] > num[2]){
        temp = num[1];
        num[1] = num[2];
        num[2] = temp;
    }

    for(i=0;i<3;i++){

        if(order[i] == 'A'){
            printf("%d",num[0]);
        }
        else if(order[i] == 'B'){
            printf("%d",num[1]);
        }
        else if(order[i] == 'C'){
            printf("%d",num[2]);
        }

        if(i < 2){
            printf(" ");
        }
    }

    return 0;
}

