#include <stdio.h>
int total(int n) { int s = 0; for (int i = 1; i <= n; i++) s += i; return s; }
int main(void) { int n; scanf("%d", &n); printf("%d\n", total(n)); return 0; }
