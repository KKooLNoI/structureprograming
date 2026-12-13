#include<stdio.h>

int main() {
    int Cherprang;
    scanf("%d", &Cherprang);
    float music = Cherprang * 0.80;
    float jameji = (Cherprang + music) / 2;
    printf("Cherprang = %.2f, music = %.2f, jameji = %.2f\n", (float)Cherprang, music, jameji);
    return 0;
}
