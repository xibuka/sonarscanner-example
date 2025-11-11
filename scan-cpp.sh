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

# SonarQube Scanner for C++ (using AutoConfig mode)
echo "Starting SonarQube scan for C++..."

# Run from C++ directory to use sonar-project.properties
cd "C++" && sonar-scanner \
  -Dsonar.host.url="$SONAR_HOST_URL" \
  -Dsonar.token="$SONAR_TOKEN"

cd ..
echo "C++ scan completed!"
