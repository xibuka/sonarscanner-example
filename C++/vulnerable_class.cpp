#include <iostream>
#include <string>
#include <cstring>

using namespace std;

class VulnerableClass {
private:
    char* data;

public:
    // Missing virtual destructor
    ~VulnerableClass() {
        delete[] data;
    }

    // Memory leak in copy constructor
    VulnerableClass(const VulnerableClass& other) {
        data = new char[100];
        strcpy(data, other.data); // Unsafe copy
    }

    // Buffer overflow
    void setData(const char* input) {
        char buffer[10];
        strcpy(buffer, input); // Buffer overflow
        data = new char[strlen(input) + 1];
        strcpy(data, input);
    }

    // Uninitialized pointer
    void processData() {
        int* ptr;
        *ptr = 10; // Uninitialized pointer usage
    }
};

// Use of deprecated functions
void unsafeStringOps(char* dest, const char* src) {
    strcpy(dest, src); // Unsafe
    strcat(dest, "more"); // Unsafe
}

// Integer division by zero
int divide(int a, int b) {
    return a / b; // No zero check
}

// Resource leak
void fileOperation() {
    FILE* fp = fopen("test.txt", "r");
    // File never closed
    char buffer[100];
    fgets(buffer, 100, fp);
}

// Dangling pointer
char* returnLocalAddress() {
    char local[100];
    return local; // Returns address of local variable
}

// Missing bounds check
void arrayAccess(int index) {
    int arr[10];
    arr[index] = 5; // No bounds check
}

int main() {
    VulnerableClass obj;
    char input[1000];
    cin >> input; // No length check
    obj.setData(input);
    return 0;
}
