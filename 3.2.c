#include<stdio.h>
int main(){
    int a;
    scanf("%d", &a);
    if(a<=0 || a >= 9999999){
        printf("0 < %d < INT_MAX\n", a);
    }
    else if(a % 2 == 0){
        printf("%d is even\n", a);
    }
    else{
        printf("%d is odd\n", a);
    }
}