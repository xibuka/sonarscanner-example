// Hardcoded credentials
const API_KEY = 'sk-1234567890abcdef';
const PASSWORD = 'admin123';

// SQL Injection vulnerability
function authenticateUser(username, password) {
    const query = `SELECT * FROM users WHERE username='${username}' AND password='${password}'`;
    // Execute query - SQL injection risk
    return db.execute(query);
}

// XSS vulnerability
function displayUserComment(comment) {
    document.getElementById('comments').innerHTML = comment; // XSS risk
}

// Command injection
function executeCommand(userInput) {
    const exec = require('child_process').exec;
    exec('ping ' + userInput, (error, stdout, stderr) => {
        console.log(stdout);
    });
}

// Insecure random number generation
function generateToken() {
    return Math.random().toString(36).substring(2); // Weak randomness
}

// Path traversal
function readFile(filename) {
    const fs = require('fs');
    return fs.readFileSync('/var/data/' + filename, 'utf8'); // Path traversal
}

// Eval usage - code injection
function processUserCode(code) {
    eval(code); // Dangerous eval
}

// No input validation
function transferMoney(amount) {
    // No validation on amount
    return processTranasction(amount);
}

// Unused variables and dead code
function unusedFunction() {
    var deadCode = "never used";
    let unusedVar = 100;
}

// == instead of ===
function compareValues(a, b) {
    if (a == b) { // Should use ===
        return true;
    }
    return false;
}

// Missing error handling
function riskyOperation() {
    JSON.parse(undefined); // Will throw error
}

// Regex DoS vulnerability
function validateEmail(email) {
    const regex = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    return regex.test(email); // Complex regex - ReDoS risk
}

// Prototype pollution
function merge(target, source) {
    for (let key in source) {
        target[key] = source[key]; // Prototype pollution
    }
}

// Insecure cookie settings
function setCookie(name, value) {
    document.cookie = name + "=" + value; // Missing secure and httpOnly flags
}
