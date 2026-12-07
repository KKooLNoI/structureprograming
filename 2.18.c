
#include<stdio.h>

int main() {

    
    char invoice[20], date[20];
    char dueDate[20], customer[50];

    char product[3][30];
    int qty[3];
    double price[3];

    double total = 0;
    double vat, amountDue;

    scanf("%19s", invoice);
    scanf("%19s", date);
    scanf("%19s", dueDate);
    scanf("%49s", customer);

    for (int i = 0; i < 3; i++) {

        scanf("%29s", product[i]);
        scanf("%d", &qty[i]);
        scanf("%lf", &price[i]);

        total += qty[i] * price[i];
    }

    vat = total * 0.07;
    amountDue = total + vat;

    
    printf("Invoice No.: %s\n", invoice);
    printf("Date: %s\n", date);
    printf("Customer: %s\n", customer);
    printf("Due Date: %s\n", dueDate);

    printf("Total Amount: %.2f\n", total);
    printf("VAT: %.2f\n", vat);
    printf("Amount Due: %.2f\n", amountDue);

    return 0;
}
