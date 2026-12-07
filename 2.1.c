#include<stdio.h>
int main(){
    int num[3];
    int sum = 0;

    for(int i=0; i<3; i++){
        scanf("%d",&num[i]);
        sum = sum+num[i];
    }

    printf("%d",sum);
    
}