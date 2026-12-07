
#include <stdio.h>

int main() {
    int a, b, c;
    
    scanf("%d", &a);
    scanf("%d", &b);
    scanf("%d", &c);

    if (a == b && b == c) {
        printf("Equal\n");
    }
    else {
        if (a <= b && a <= c) {
            printf("%d is the lowest\n", a);
        }
        else if (b <= a && b <= c) {
            printf("%d is the lowest\n", b);
        }
        else {
            printf("%d is the lowest\n", c);
        }

        if (a >= b && a >= c) {
            printf("%d is the greatest\n", a);
        }
        else if (b >= a && b >= c) {
            printf("%d is the greatest\n", b);
        }
        else {
            printf("%d is the greatest\n", c);
        }
    }

    return 0;
}
