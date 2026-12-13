#include<stdio.h>
int main(){
    float r,area;
    float PI = 3.14159;

    scanf("%f",&r);

    area = PI * r * r;

    if(area <= 300){
        printf("%f small",area);
    }
    else{
        printf("%f large",area);
    }

    return 0;
}

