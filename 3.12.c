#include<stdio.h>

int main() {
    float base, height, area;

    scanf("%f", &base);
    scanf("%f", &height);

    area = 0.5 * base * height;

    printf("Area = %.2f\n", area);

    return 0;
}
