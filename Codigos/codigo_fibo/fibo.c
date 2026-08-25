#include <stdio.h>

int main() {
	int cant, num1=0, num2=1, res;
	printf("Escribe cuantos valores de la serie fibonacci quieres: ");
	scanf("%d",&cant);
	for (int i=0; i < cant; i++) {
		res = num1 + num2;
		printf("%d\n",res);;
		num1 = num2;
		num2 = res;
	}
}
