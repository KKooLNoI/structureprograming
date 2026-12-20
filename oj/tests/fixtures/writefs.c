#include <stdio.h>
int main(){ FILE *f = fopen("/work/evil.txt","w"); puts(f ? "WRITABLE" : "READONLY"); return 0; }
