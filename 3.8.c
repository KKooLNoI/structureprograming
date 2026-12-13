#include<stdio.h>
int main() {
    double s;
    scanf("%lf", &s);
    if (s >= 80) printf("A\n");
    else if (s >= 70) printf("B\n");
    else if (s >= 60) printf("C\n");
    else if (s >= 50) printf("D\n");
    else printf("F\n");
    return 0;
}
