
#include<stdio.h>

int main(){
    long long x;

    scanf("%lld",&x);

    if(x <= 0 || x >= 2147483647LL){
        printf("0 < %lld < INT_MAX",x);
    }
    else if(x % 2 == 0){
        printf("%lld is even",x);
    }
    else{
        printf("%lld is odd",x);
    }

    return 0;
}

