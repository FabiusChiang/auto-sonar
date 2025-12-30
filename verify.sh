#!/bin/bash

set -e

echo "========================================="
echo "Verification Script"
echo "========================================="

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

ERRORS=0

# Check 1: Maven project structure
echo -e "${YELLOW}Checking Maven project structure...${NC}"
if [ -f "pom.xml" ]; then
    echo -e "${GREEN}✓ pom.xml exists${NC}"
else
    echo -e "${RED}✗ pom.xml missing${NC}"
    ERRORS=$((ERRORS + 1))
fi

if [ -d "src/main/java" ] && [ -d "src/test/java" ]; then
    echo -e "${GREEN}✓ Source directories exist${NC}"
else
    echo -e "${RED}✗ Source directories missing${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check 2: Docker files
echo -e "${YELLOW}Checking Docker configuration...${NC}"
if [ -f "docker-compose.yml" ]; then
    echo -e "${GREEN}✓ docker-compose.yml exists${NC}"
    if docker-compose config > /dev/null 2>&1; then
        echo -e "${GREEN}✓ docker-compose.yml syntax is valid${NC}"
    else
        echo -e "${RED}✗ docker-compose.yml syntax error${NC}"
        ERRORS=$((ERRORS + 1))
    fi
else
    echo -e "${RED}✗ docker-compose.yml missing${NC}"
    ERRORS=$((ERRORS + 1))
fi

if [ -f "Dockerfile" ]; then
    echo -e "${GREEN}✓ Dockerfile exists${NC}"
else
    echo -e "${RED}✗ Dockerfile missing${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check 3: SonarQube configuration
echo -e "${YELLOW}Checking SonarQube configuration...${NC}"
if [ -f "sonar-project.properties" ]; then
    echo -e "${GREEN}✓ sonar-project.properties exists${NC}"
else
    echo -e "${RED}✗ sonar-project.properties missing${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check 4: Pipeline script
echo -e "${YELLOW}Checking pipeline script...${NC}"
if [ -f "pipeline.sh" ]; then
    echo -e "${GREEN}✓ pipeline.sh exists${NC}"
    if [ -x "pipeline.sh" ]; then
        echo -e "${GREEN}✓ pipeline.sh is executable${NC}"
    else
        echo -e "${YELLOW}⚠ pipeline.sh is not executable${NC}"
    fi
    if bash -n pipeline.sh 2>/dev/null; then
        echo -e "${GREEN}✓ pipeline.sh syntax is valid${NC}"
    else
        echo -e "${RED}✗ pipeline.sh syntax error${NC}"
        ERRORS=$((ERRORS + 1))
    fi
else
    echo -e "${RED}✗ pipeline.sh missing${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check 5: Cursor rules
echo -e "${YELLOW}Checking Cursor configuration...${NC}"
if [ -f ".cursor/rules/auto-sonar.mdc" ]; then
    echo -e "${GREEN}✓ .cursor/rules/auto-sonar.mdc exists${NC}"
else
    echo -e "${RED}✗ .cursor/rules/auto-sonar.mdc missing${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check 6: Maven build
echo -e "${YELLOW}Checking Maven build...${NC}"
if mvn clean compile -q > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Maven project compiles${NC}"
else
    echo -e "${RED}✗ Maven compilation failed${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Check 7: Tests
echo -e "${YELLOW}Checking tests...${NC}"
if mvn test -q > /dev/null 2>&1; then
    echo -e "${GREEN}✓ All tests pass${NC}"
else
    echo -e "${RED}✗ Tests failed${NC}"
    ERRORS=$((ERRORS + 1))
fi

# Summary
echo ""
echo "========================================="
if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}All checks passed!${NC}"
    echo "========================================="
    exit 0
else
    echo -e "${RED}Found $ERRORS error(s)${NC}"
    echo "========================================="
    exit 1
fi

