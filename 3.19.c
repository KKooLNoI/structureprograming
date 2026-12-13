#include<stdio.h>
int main(){
    int x,y,answer;

    scanf("%d %d",&x,&y);

    if(x == y){
        answer = 1;
    }
    else{
        answer = (y + x - 1) / x;

        if(answer < 2){
            answer = 2;
        }
    }

    printf("%d",answer);

    return 0;
}

