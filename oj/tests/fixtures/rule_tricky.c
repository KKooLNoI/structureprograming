#include <stdio.h>
/* for while do */ // for
int total(int n) { return n * (n + 1) / 2; }
int main(void) { int n; scanf("%d", &n); printf("%d\n", total(n)); puts("// for while"); return 0; }
