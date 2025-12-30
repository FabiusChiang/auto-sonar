# Auto-Sonar: Automated Code Quality Pipeline

This project implements an automated code quality pipeline that integrates SonarQube analysis with the development workflow, including AI-assisted issue resolution.

## Features

- Maven-based Spring Boot web application with REST API
- Docker Compose setup for local development
- SonarQube integration for code quality analysis
- Automated pipeline script for build, test, and analysis
- Cursor AI rules for automated issue fixing

## Prerequisites

- Java 21
- Maven 3.9+
- Docker and Docker Compose
- SonarQube (via Docker Compose)

## Quick Start

### 1. Start Services

```bash
docker-compose up -d
```

This will start:
- PostgreSQL database for SonarQube
- SonarQube server (available at http://localhost:9000)
- Application container (for development)

### 2. Access SonarQube

1. Open http://localhost:9000
2. Default credentials:
   - Username: `admin`
   - Password: `admin`
3. Change the password when prompted (or use the default for development)

### 3. Get SonarQube Token

1. Go to User > My Account > Security
2. Generate a new token
3. Export it as an environment variable:
   ```bash
   export SONAR_TOKEN=your_token_here
   ```

### 4. Run the Pipeline

```bash
chmod +x pipeline.sh
./pipeline.sh
```

The pipeline will:
1. Build the application (`mvn clean install`)
2. Run tests
3. Execute SonarQube analysis
4. Export results to `./sonar-reports/sonar-report.json`

### 5. Use Cursor AI to Fix Issues

The `.cursor/rules/auto-sonar.mdc` file contains instructions for Cursor AI to:
- Read the SonarQube report
- Automatically fix identified issues
- Verify fixes with `mvn clean install`

Simply ask Cursor to fix SonarQube issues, and it will follow the rules defined in `.cursor/rules/auto-sonar.mdc`.

## Project Structure

```
.
├── src/
│   ├── main/
│   │   ├── java/com/terrapin/autosonar/
│   │   │   ├── AutoSonarApplication.java
│   │   │   ├── controller/
│   │   │   │   └── ApiController.java
│   │   │   └── model/
│   │   │       └── Message.java
│   │   └── resources/
│   │       └── application.properties
│   └── test/
│       └── java/com/terrapin/autosonar/
├── docker-compose.yml
├── Dockerfile
├── pom.xml
├── sonar-project.properties
├── pipeline.sh
└── .cursor/
    └── rules/
        └── auto-sonar.mdc
```

## API Endpoints

- `GET /api/health` - Health check endpoint
- `GET /api/greet/{name}` - Greeting endpoint
- `POST /api/echo` - Echo endpoint

## Development

### Run Locally (without Docker)

```bash
mvn spring-boot:run
```

The application will be available at http://localhost:8080

### Run Tests

```bash
mvn test
```

### Build

```bash
mvn clean install
```

### SonarQube Analysis

```bash
mvn sonar:sonar \
  -Dsonar.host.url=http://localhost:9000 \
  -Dsonar.login=${SONAR_TOKEN}
```

## Configuration

### SonarQube Settings

Edit `sonar-project.properties` to customize SonarQube analysis settings.

### Application Settings

Edit `src/main/resources/application.properties` for application configuration.

## Troubleshooting

### SonarQube Not Ready

If the pipeline fails because SonarQube is not ready:
- Wait a few minutes after starting Docker Compose
- Check SonarQube logs: `docker-compose logs sonarqube`
- Verify SonarQube is accessible: `curl http://localhost:9000/api/system/status`

### Authentication Issues

If you encounter authentication errors:
- Ensure you've generated a SonarQube token
- Export it as `SONAR_TOKEN` environment variable
- For development, you can use default `admin:admin` credentials

### Port Conflicts

If ports 8080 or 9000 are already in use:
- Change ports in `docker-compose.yml`
- Update `application.properties` for the application port
- Update `SONAR_HOST_URL` in pipeline script

## License

This is a spike/prototype project for demonstration purposes.

