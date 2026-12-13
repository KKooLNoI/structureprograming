#include<stdio.h>
int main(){
	char a[20],b[20];
	double h1,h2;
	scanf("%99s %lf %99s %lf",a ,&h1,b,&h2);
	if(h1>h2){
		printf("%s is taller than %s = %.2lf",a,b,h1-h2);
	}
	else if(h2>h1){
		printf("%s is taller than %s = %.2lf",b,a,h2-h1);
	}
	else{
		printf("%s and %s are the same heigt\n",a,b);
	}
	
}
