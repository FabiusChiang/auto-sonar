#!/bin/bash

set -e

echo "========================================="
echo "Auto-Sonar Pipeline"
echo "========================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
SONAR_HOST_URL="${SONAR_HOST_URL:-http://localhost:9000}"
SONAR_TOKEN="${SONAR_TOKEN:-}"
REPORT_DIR="./sonar-reports"
REPORT_FILE="${REPORT_DIR}/sonar-report.json"

# Step 1: Build Phase
echo -e "${YELLOW}[1/4] Building application...${NC}"
mvn clean install -DskipTests || {
    echo -e "${RED}Build failed!${NC}"
    exit 1
}
echo -e "${GREEN}Build successful!${NC}"

# Step 2: Run Tests
echo -e "${YELLOW}[2/4] Running tests...${NC}"
mvn test || {
    echo -e "${RED}Tests failed!${NC}"
    exit 1
}
echo -e "${GREEN}Tests passed!${NC}"

# Step 3: SonarQube Analysis
echo -e "${YELLOW}[3/4] Running SonarQube analysis...${NC}"

# Wait for SonarQube to be ready
echo "Waiting for SonarQube to be ready..."
max_attempts=30
attempt=0
while [ $attempt -lt $max_attempts ]; do
    if curl -s -f "${SONAR_HOST_URL}/api/system/status" > /dev/null 2>&1; then
        echo -e "${GREEN}SonarQube is ready!${NC}"
        break
    fi
    attempt=$((attempt + 1))
    echo "Attempt $attempt/$max_attempts: SonarQube not ready, waiting 5 seconds..."
    sleep 5
done

if [ $attempt -eq $max_attempts ]; then
    echo -e "${RED}SonarQube is not available after ${max_attempts} attempts${NC}"
    exit 1
fi

# Run SonarQube analysis
if [ -n "$SONAR_TOKEN" ]; then
    mvn sonar:sonar \
        -Dsonar.host.url="${SONAR_HOST_URL}" \
        -Dsonar.login="${SONAR_TOKEN}" \
        -Dsonar.projectKey=auto-sonar \
        -Dsonar.organization=default-organization || {
        echo -e "${RED}SonarQube analysis failed!${NC}"
        exit 1
    }
else
    # Use default admin credentials for development
    mvn sonar:sonar \
        -Dsonar.host.url="${SONAR_HOST_URL}" \
        -Dsonar.login=admin \
        -Dsonar.password=admin \
        -Dsonar.projectKey=auto-sonar \
        -Dsonar.organization=default-organization || {
        echo -e "${RED}SonarQube analysis failed!${NC}"
        exit 1
    }
fi

echo -e "${GREEN}SonarQube analysis completed!${NC}"

# Step 4: Export Results
echo -e "${YELLOW}[4/4] Exporting SonarQube results...${NC}"

# Create report directory
mkdir -p "${REPORT_DIR}"

# Get project key
PROJECT_KEY="auto-sonar"

# Fetch issues from SonarQube API
if [ -n "$SONAR_TOKEN" ]; then
    curl -s -u "${SONAR_TOKEN}:" \
        "${SONAR_HOST_URL}/api/issues/search?componentKeys=${PROJECT_KEY}&resolved=false" \
        > "${REPORT_FILE}" || {
        echo -e "${RED}Failed to fetch issues from SonarQube${NC}"
        exit 1
    }
else
    # Try without authentication (for default admin/admin)
    curl -s -u "admin:admin" \
        "${SONAR_HOST_URL}/api/issues/search?componentKeys=${PROJECT_KEY}&resolved=false" \
        > "${REPORT_FILE}" || {
        echo -e "${YELLOW}Warning: Failed to fetch issues. You may need to set SONAR_TOKEN${NC}"
        # Create empty report
        echo '{"issues": [], "total": 0}' > "${REPORT_FILE}"
    }
fi

# Also fetch project status
if [ -n "$SONAR_TOKEN" ]; then
    curl -s -u "${SONAR_TOKEN}:" \
        "${SONAR_HOST_URL}/api/qualitygates/project_status?projectKey=${PROJECT_KEY}" \
        > "${REPORT_DIR}/quality-gate.json" || true
else
    curl -s -u "admin:admin" \
        "${SONAR_HOST_URL}/api/qualitygates/project_status?projectKey=${PROJECT_KEY}" \
        > "${REPORT_DIR}/quality-gate.json" || true
fi

echo -e "${GREEN}Results exported to ${REPORT_FILE}${NC}"
echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}Pipeline completed successfully!${NC}"
echo -e "${GREEN}=========================================${NC}"

