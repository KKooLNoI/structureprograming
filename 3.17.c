#include<stdio.h>
int main(){
    int money;
    int a,b,c,d,e,f,g;

    scanf("%d",&money);

    a = money / 1000;
    money = money % 1000;

    b = money / 500;
    money = money % 500;

    c = money / 100;
    money = money % 100;

    d = money / 50;
    money = money % 50;

    e = money / 20;
    money = money % 20;

    f = money / 10;
    money = money % 10;

    g = money / 1;

    printf("%d %d %d %d %d %d %d",
    a,b,c,d,e,f,g);

    return 0;
}

