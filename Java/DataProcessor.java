import java.util.*;
import java.io.*;

public class DataProcessor {
    // Code smells and quality issues

    // Too many parameters
    public void processData(String a, String b, String c, String d, String e, String f, String g, String h) {
        // Complex method
    }

    // High cognitive complexity
    public int calculateComplexValue(int x) {
        if (x > 0) {
            if (x < 10) {
                if (x % 2 == 0) {
                    if (x > 5) {
                        return x * 2;
                    } else {
                        return x + 1;
                    }
                } else {
                    return x - 1;
                }
            } else {
                return x / 2;
            }
        } else {
            return 0;
        }
    }

    // Resource leak
    public void readData() throws IOException {
        FileInputStream fis = new FileInputStream("data.txt");
        fis.read(); // Resource not closed
    }

    // NullPointerException risk
    public void processString(String input) {
        System.out.println(input.length()); // No null check
    }

    // Empty catch block
    public void riskyOperation() {
        try {
            int result = 10 / 0;
        } catch (Exception e) {
            // Empty catch block
        }
    }
}
