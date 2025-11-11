#!/bin/bash

# Load SonarQube configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$SCRIPT_DIR/sonar-config.sh" ]; then
    source "$SCRIPT_DIR/sonar-config.sh"
else
    echo "ERROR: sonar-config.sh not found!"
    echo "Please create sonar-config.sh with your SonarQube server URL and token."
    exit 1
fi

# Verify configuration is set
if [ -z "$SONAR_HOST_URL" ] || [ -z "$SONAR_TOKEN" ]; then
    echo "ERROR: SonarQube configuration not properly set!"
    echo "Please ensure sonar-config.sh contains:"
    echo "  export SONAR_HOST_URL=\"http://localhost:9000\""
    echo "  export SONAR_TOKEN=\"your-sonarqube-token-here\""
    exit 1
fi

# Master script to run all SonarQube scans
echo "=========================================="
echo "Starting SonarQube Analysis for All Projects"
echo "SonarQube Server: $SONAR_HOST_URL"
echo "=========================================="
echo ""

# Make all scan scripts executable
chmod +x scan-java.sh
chmod +x scan-c.sh
chmod +x scan-cpp.sh
chmod +x scan-csharp.sh
chmod +x scan-cobol.sh
chmod +x scan-javascript.sh
chmod +x scan-plsql.sh
chmod +x scan-html.sh

# Run each scan
echo "1/8 - Scanning Java..."
./scan-java.sh
echo ""

echo "2/8 - Scanning C..."
./scan-c.sh
echo ""

echo "3/8 - Scanning C++..."
./scan-cpp.sh
echo ""

echo "4/8 - Scanning C#..."
./scan-csharp.sh
echo ""

echo "5/8 - Scanning COBOL..."
./scan-cobol.sh
echo ""

echo "6/8 - Scanning JavaScript..."
./scan-javascript.sh
echo ""

echo "7/8 - Scanning PL/SQL..."
./scan-plsql.sh
echo ""

echo "8/8 - Scanning HTML..."
./scan-html.sh
echo ""

echo "=========================================="
echo "All scans completed!"
echo "View results at: $SONAR_HOST_URL"
echo "=========================================="
