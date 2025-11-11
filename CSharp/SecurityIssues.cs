using System;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.IO;
using System.Web;

namespace VulnerableApp
{
    public class SecurityIssues
    {
        // Hardcoded credentials
        private const string PASSWORD = "Admin123!";
        private const string API_KEY = "sk-1234567890abcdef";

        // SQL Injection vulnerability
        public bool AuthenticateUser(string username, string password)
        {
            SqlConnection conn = new SqlConnection("Server=localhost;Database=test;");
            string query = "SELECT * FROM Users WHERE Username='" + username + "' AND Password='" + password + "'";
            SqlCommand cmd = new SqlCommand(query, conn);
            conn.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            return reader.HasRows;
        }

        // Weak cryptography - MD5
        public string HashPassword(string password)
        {
            MD5 md5 = MD5.Create();
            byte[] hash = md5.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
            return Convert.ToBase64String(hash);
        }

        // Path traversal
        public string ReadUserFile(string filename)
        {
            string path = "C:\\Data\\" + filename;
            return File.ReadAllText(path);
        }

        // Command injection
        public void ExecuteCommand(string userInput)
        {
            System.Diagnostics.Process.Start("cmd.exe", "/c " + userInput);
        }

        // XSS vulnerability (if used in web context)
        public string DisplayUserInput(string input)
        {
            return "<div>" + input + "</div>"; // No encoding
        }

        // Resource leak
        public void ProcessFile()
        {
            FileStream fs = new FileStream("data.txt", FileMode.Open);
            // Stream never closed
        }

        // Null reference exception risk
        public void ProcessData(string data)
        {
            Console.WriteLine(data.Length); // No null check
        }

        // Empty catch block
        public void RiskyOperation()
        {
            try
            {
                int divisor = 0;
                int result = 10 / divisor;  // Runtime division by zero
            }
            catch (Exception ex)
            {
                // Empty catch block
            }
        }
    }
}
