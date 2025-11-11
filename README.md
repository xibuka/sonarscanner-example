# SonarQube Local Scan Project

This project contains sample code files with security vulnerabilities and code quality issues for testing SonarQube analysis across multiple programming languages.

## Project Structure

```
localscan/
├── Java/                 # Java source files
├── C/                    # C source files
├── C++/                  # C++ source files
├── CSharp/               # C# source files
├── COBOL/                # COBOL source files
├── JavaScript/           # JavaScript source files
├── PL-SQL/               # PL/SQL source files
├── HTML/                 # HTML source files
└── scan-*.sh            # Scanner scripts
```

## SonarQube Projects Configuration

The following project keys are configured for SonarQube server at `http://localhost:9000`:

- **localJava** - Java project
- **localC** - C project
- **localCpp** - C++ project
- **localCSharp** - C# project
- **localCOBOL** - COBOL project
- **localJS** - JavaScript project
- **localPL** - PL/SQL project
- **localHTML** - HTML project

## Prerequisites

1. **SonarQube Server** running (default: `http://localhost:9000`)
2. **SonarScanner CLI** installed and available in PATH
   - Download from: https://docs.sonarsource.com/sonarqube/latest/analyzing-source-code/scanners/sonarscanner/
   - Extract and add to PATH: `export PATH=$PATH:/path/to/sonar-scanner/bin`
3. **Projects created** in SonarQube with the project keys listed above
4. **SonarQube authentication token** generated from your SonarQube server

## Installation

### 1. Installing SonarScanner CLI

**macOS (Homebrew):**
```bash
brew install sonar-scanner
```

**Manual Installation:**
1. Download from: https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/
2. Extract the archive
3. Add to PATH:
   ```bash
   export PATH=$PATH:/path/to/sonar-scanner-x.x.x/bin
   ```

### 2. Configure SonarQube Credentials

Edit the `sonar-config.sh` file with your SonarQube server URL and authentication token:

```bash
export SONAR_HOST_URL="http://localhost:9000"
export SONAR_TOKEN="your-sonarqube-token-here"
```

**How to generate a SonarQube token:**
1. Log in to your SonarQube server
2. Go to: User > My Account > Security > Tokens
3. Generate a new token and copy it
4. Update the token in your `sonar-config.sh` file

**Note:** The `sonar-config.sh` file is in `.gitignore` to prevent credentials from being committed to version control.

### 3. Language-Specific Requirements

**For C# projects:**
- Install .NET SDK: https://dotnet.microsoft.com/download
- Install SonarScanner for .NET:
  ```bash
  dotnet tool install --global dotnet-sonarscanner
  ```

**For Java projects:**
- Install Java JDK (version 11 or higher)

## Usage

### Run All Scans

To scan all projects at once:

```bash
./scan-all.sh
```

### Run Individual Scans

To scan a specific language:

```bash
./scan-java.sh        # Scan Java code
./scan-c.sh           # Scan C code
./scan-cpp.sh         # Scan C++ code
./scan-csharp.sh      # Scan C# code
./scan-cobol.sh       # Scan COBOL code
./scan-javascript.sh  # Scan JavaScript code
./scan-plsql.sh       # Scan PL/SQL code
./scan-html.sh        # Scan HTML code
```

## Viewing Results

After running the scans, view the results in your SonarQube dashboard:

- **Main Dashboard**: http://localhost:9000
- **Java Project**: http://localhost:9000/dashboard?id=localJava
- **C Project**: http://localhost:9000/dashboard?id=localC
- **C++ Project**: http://localhost:9000/dashboard?id=localCpp
- **C# Project**: http://localhost:9000/dashboard?id=localCSharp
- **COBOL Project**: http://localhost:9000/dashboard?id=localCOBOL
- **JavaScript Project**: http://localhost:9000/dashboard?id=localJS
- **PL/SQL Project**: http://localhost:9000/dashboard?id=localPL
- **HTML Project**: http://localhost:9000/dashboard?id=localHTML

## Expected Issues

The sample code files contain intentional vulnerabilities and code quality issues that SonarQube should detect:

### Security Vulnerabilities
- SQL Injection
- Command Injection
- Path Traversal
- Cross-Site Scripting (XSS)
- Hardcoded Credentials
- Weak Cryptography (MD5, weak random)
- Buffer Overflow
- Use After Free
- Memory Leaks

### Code Quality Issues
- High Cognitive Complexity
- Dead Code
- Unused Variables
- Resource Leaks
- Missing Exception Handling
- Empty Catch Blocks
- Code Smells

## Troubleshooting

### SonarScanner Not Found
If you get "command not found: sonar-scanner":
1. Install sonar-scanner using the instructions above
2. Verify installation: `sonar-scanner --version`

### Connection Refused
If you get connection errors:
1. Verify SonarQube is running: `http://localhost:9000`
2. Check if port 9000 is available
3. Verify the token is correct

### Project Not Found
If you get "Project does not exist" errors:
1. Ensure all projects are created in SonarQube with the correct project keys
2. Or create them manually through the SonarQube UI

### Authentication Failed
If you get authentication errors:
1. Verify the token is valid in SonarQube: User > My Account > Security > Tokens
2. Update the token in all scan scripts if needed

## License

This is sample code for testing purposes only. Contains intentional security vulnerabilities - DO NOT use in production!
