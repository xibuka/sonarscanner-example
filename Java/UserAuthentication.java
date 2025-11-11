import java.sql.*;
import java.util.Scanner;
import java.io.*;

public class UserAuthentication {
    private static String password = "hardcoded123"; // Hardcoded password vulnerability

    // SQL Injection vulnerability
    public boolean authenticateUser(String username, String password) throws SQLException {
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/db", "root", "root");
        Statement stmt = conn.createStatement();
        String query = "SELECT * FROM users WHERE username='" + username + "' AND password='" + password + "'";
        ResultSet rs = stmt.executeQuery(query); // SQL Injection
        return rs.next();
    }

    // Command Injection vulnerability
    public void executeCommand(String userInput) throws IOException {
        Runtime.getRuntime().exec("ping " + userInput); // Command injection
    }

    // Path Traversal vulnerability
    public String readFile(String filename) throws IOException {
        File file = new File("/var/data/" + filename); // Path traversal
        BufferedReader br = new BufferedReader(new FileReader(file));
        return br.readLine();
    }

    // Weak cryptography
    public String encryptPassword(String pwd) {
        return String.valueOf(pwd.hashCode()); // Weak hash
    }

    // Unused variables and dead code
    public void unusedMethod() {
        int unusedVariable = 10;
        String deadCode = "never used";
    }
}
