#include<stdio.h>
int main(){
    char text[3][100];
    int i;
    for(i=0;i<3;i++){
        scanf("%99s",text[i]);
    }
    for(i=0;i<3;i++){
        printf("%s",text[i]);
    }
}