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

# SonarQube Scanner for Java
echo "Starting SonarQube scan for Java..."

# Create build directory for compiled classes
mkdir -p Java/build/classes

# Compile Java files (required for proper analysis)
echo "Compiling Java files..."
javac -d Java/build/classes Java/*.java 2>/dev/null || echo "Note: Compilation warnings/errors may occur due to intentional vulnerabilities"

# Run SonarQube scanner from Java directory
cd Java && sonar-scanner \
  -Dsonar.host.url="$SONAR_HOST_URL" \
  -Dsonar.token="$SONAR_TOKEN"

cd ..
echo "Java scan completed!"
