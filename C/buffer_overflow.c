#include <stdio.h>
#include <string.h>
#include <stdlib.h>

// Buffer overflow vulnerability
void unsafeCopy(char *input) {
    char buffer[10];
    strcpy(buffer, input); // Buffer overflow risk
    printf("%s\n", buffer);
}

// Use after free
void useAfterFree() {
    char *ptr = (char *)malloc(100);
    free(ptr);
    strcpy(ptr, "data"); // Use after free
}

// Memory leak
void memoryLeak() {
    int *data = (int *)malloc(100 * sizeof(int));
    // Memory never freed
}

// Format string vulnerability
void formatString(char *user_input) {
    printf(user_input); // Format string vulnerability
}

// Integer overflow
int addNumbers(int a, int b) {
    return a + b; // No overflow check
}

// Uninitialized variable
void uninitializedVar() {
    int x;
    printf("Value: %d\n", x); // Uninitialized
}

// Null pointer dereference
void nullPointer() {
    char *ptr = NULL;
    *ptr = 'A'; // Null pointer dereference
}

int main() {
    char input[100];
    gets(input); // Unsafe function
    unsafeCopy(input);
    return 0;
}
