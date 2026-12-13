#include<stdio.h>
int main(){
    float price,total,tax,pay;
    int amount;

    scanf("%f",&price);
    scanf("%d",&amount);

    total = price * amount;
    tax = total * 0.07;

    pay = (total + tax) / 2;

    printf("%.2f",pay);

    return 0;
}

