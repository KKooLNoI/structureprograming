#include <stdio.h>
int total(int n) { return n * (n + 1) / 2; }
int main(void) { int n; scanf("%d", &n); printf("%d\n", total(n)); return 0; }
