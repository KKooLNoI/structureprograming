#include<stdio.h>
int main(){
	int temp;
	scanf("%d",&temp);
	if(temp>80){
		printf("High");
	}
	else if(temp<80 || temp>50){
		printf("Medium");
	}
	else{
		printf("Low");
	}
}
