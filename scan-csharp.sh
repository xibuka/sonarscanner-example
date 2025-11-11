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

# SonarQube Scanner for C#
echo "Starting SonarQube scan for C#..."

# Check if .NET SDK is installed
if ! command -v dotnet &> /dev/null; then
    echo "ERROR: .NET SDK is not installed. C# analysis requires .NET SDK and SonarScanner for .NET."
    echo "Please install .NET SDK from: https://dotnet.microsoft.com/download"
    echo "Then install SonarScanner for .NET: dotnet tool install --global dotnet-sonarscanner"
    exit 1
fi

# Add .NET tools to PATH
export PATH="$HOME/.dotnet/tools:$PATH"

# Check if dotnet-sonarscanner is installed
if ! command -v dotnet-sonarscanner &> /dev/null; then
    echo "WARNING: SonarScanner for .NET is not installed. Installing now..."
    dotnet tool install --global dotnet-sonarscanner
fi

cd CSharp

# Begin SonarQube analysis
dotnet sonarscanner begin \
  /k:"localCSharp" \
  /n:"C# Security Test" \
  /v:"1.0" \
  /d:sonar.host.url="$SONAR_HOST_URL" \
  /d:sonar.token="$SONAR_TOKEN"

# Build the project (required for C# analysis)
echo "Building C# project..."
dotnet build SecurityIssues.csproj

# End SonarQube analysis and upload results
dotnet sonarscanner end \
  /d:sonar.token="$SONAR_TOKEN"

cd ..
echo "C# scan completed!"
