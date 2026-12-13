#include<stdio.h>
int main() {
    int menu;
    double amt, balance = 5000.50;
    scanf("%d %lf", &menu, &amt);
    if (menu == 1) balance += amt;
    else if (menu == 2) balance -= amt;
    printf("%.1f\n", balance);
    return 0;
}
