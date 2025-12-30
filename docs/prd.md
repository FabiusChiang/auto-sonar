# Auto-Sonar: Automated Code Quality Pipeline

## Overview

This project aims to create an automated code quality pipeline that integrates SonarQube analysis with the development workflow. The system will automatically analyze code, generate reports, and provide automated fixes for code quality issues.

## Objectives

1. Establish a Maven-based web application boilerplate with REST API capabilities
2. Set up a containerized development environment using Docker Compose
3. Integrate SonarQube for continuous code quality analysis
4. Automate the code quality feedback loop with AI-assisted issue resolution

## Requirements

### 1. Maven Project Boilerplate

- Create a Maven project structure with standard directory layout
- Implement a simple web application (e.g., Spring Boot or similar framework)
- Include a basic REST API with at least one endpoint
- Configure Maven build lifecycle (compile, test, package, install)
- Include sample unit tests to validate the pipeline

### 2. Docker Compose Configuration

- **Application Container**: Run the Maven web application
- **SonarQube Server Container**: Run SonarQube server for code analysis
- **Database Container** (if required): Support SonarQube's database needs
- Configure networking between containers
- Set up volume mounts for data persistence
- Include environment variable configuration

### 3. SonarQube Integration

- Configure SonarQube scanner to analyze the Maven project
- Set up automatic code analysis trigger after successful builds
- Configure SonarQube project settings and quality gates
- Ensure proper authentication and project key configuration

### 4. Automated Pipeline

- **Build Phase**: Execute `mvn clean install` to build and test the application
- **Analysis Phase**: Automatically trigger SonarQube analysis after successful build
- **Report Generation**: Extract SonarQube analysis results
- **Report Storage**: Save analysis results to a local file (JSON/XML format)

### 5. Cursor AI Integration Rule

- Create a Cursor rule/configuration in `.mdc` format (`.cursor/rules/*.mdc`) that:
  - Reads the SonarQube analysis report from the local file
  - Identifies code quality issues (bugs, vulnerabilities, code smells)
  - Automatically fixes identified issues in the codebase
  - Re-runs `mvn clean install` to verify fixes don't break tests
  - Iterates until all issues are resolved or maximum iterations reached

## Technical Specifications

### Technology Stack
- **Build Tool**: Maven 3.x
- **Java Version**: Java 21
- **Web Framework**: Spring Boot
- **Containerization**: Docker & Docker Compose
- **Code Quality**: SonarQube (latest LTS version)
- **Report Format**: JSON or XML

### Project Structure
```
project-root/
├── src/
│   ├── main/
│   │   ├── java/
│   │   └── resources/
│   └── test/
├── docker-compose.yml
├── pom.xml
├── sonar-project.properties
└── .cursor/
    └── rules/
        └── *.mdc (Cursor rules in MDC format)
```

## Success Criteria

- [ ] Maven project builds successfully with `mvn clean install`
- [ ] Web application starts and responds to API requests
- [ ] Docker Compose successfully starts all services
- [ ] SonarQube analysis runs automatically after build
- [ ] Analysis results are saved to a local file
- [ ] Cursor rule can read and parse the analysis report
- [ ] Automated fixes are applied without breaking existing tests
- [ ] Pipeline completes end-to-end without manual intervention

## Workflow

1. Developer makes code changes
2. Build is triggered (`mvn clean install`)
3. If build succeeds, SonarQube analysis is automatically executed
4. Analysis results are exported and saved locally
5. Cursor rule reads the report and identifies issues
6. Cursor rule applies automated fixes
7. Build is re-run to verify fixes
8. Process repeats until all issues are resolved or threshold is met

## Future Enhancements (Optional)

- Integration with CI/CD pipelines (GitHub Actions, Jenkins, etc.)
- Support for multiple programming languages
- Custom quality gate rules
- Historical trend analysis
- Integration with version control hooks