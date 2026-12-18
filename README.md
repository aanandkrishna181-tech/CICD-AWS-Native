# CI/CD Pipeline with AWS Native

### TCS iON Applied Industry Project

An end-to-end Continuous Integration and Continuous Deployment (CI/CD) project built using native AWS Developer Tools. This project automates source integration, application testing, and deployment to an Amazon EC2 instance.

## Project Overview

This project demonstrates how to build an automated software delivery pipeline using AWS services.

Whenever code is pushed to the GitHub `main` branch, AWS CodePipeline automatically starts the workflow, AWS CodeBuild validates and tests the application, and AWS CodeDeploy deploys the application to an EC2 instance.

## Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
AWS CodePipeline
    |
    v
AWS CodeBuild
(Build and Test)
    |
    v
AWS CodeDeploy
    |
    v
Amazon EC2
(Ubuntu Server)
    |
    v
Nginx + Gunicorn + Flask
    |
    v
Live Web Application
```

## AWS Services Used

| Service | Purpose |
|---|---|
| AWS CodePipeline | Automates the CI/CD workflow |
| AWS CodeBuild | Builds and tests the application |
| AWS CodeDeploy | Automates application deployment |
| Amazon EC2 | Hosts the Flask application |
| Amazon S3 | Stores pipeline artifacts |
| AWS IAM | Manages roles and permissions |
| Amazon CloudWatch | Stores build logs and monitoring information |

## Technologies

- Python
- Flask
- Gunicorn
- Nginx
- Git and GitHub
- Bash scripting
- YAML
- Linux (Ubuntu)
- AWS Cloud

## Application Features

- Flask-based web application
- Application health-check endpoint
- Automated build and validation
- Automated deployment to EC2
- Nginx reverse proxy configuration
- Gunicorn application server
- Systemd service management

## CI/CD Workflow

1. Source: GitHub provides the application source code.
2. Build: CodeBuild installs Python dependencies and performs syntax and health tests.
3. Deploy: CodeDeploy deploys the build artifact to the EC2 instance.
4. Run: Gunicorn serves the Flask application, while Nginx handles HTTP traffic.
5. Verify: The `/health` endpoint confirms application availability.

## Live Application

**Application:** http://16.178.150.103/

**Health Check:** http://16.178.150.103/health

Expected health response:

```json
{
  "status": "healthy",
  "application": "AWS CI/CD Pipeline",
  "version": "1.0.0"
}
```

## GitHub Repository

https://github.com/aanandkrishna181-tech/CICD-AWS-Native

## Project Verification

The complete pipeline was successfully executed:

- GitHub Source: Succeeded
- AWS CodeBuild: Succeeded
- AWS CodeDeploy: Succeeded
- EC2 application health check: Healthy
- Deployed application version: 1.0.0

## Learning Outcomes

- Understanding AWS-native CI/CD architecture
- Configuring GitHub integration with AWS
- Automating application builds and tests
- Deploying applications using AWS CodeDeploy
- Managing EC2 instances and IAM roles
- Working with Linux, Nginx, Gunicorn, and systemd
- Troubleshooting real-world CI/CD pipeline failures

## Version

**1.0.0**

**Project Type:** TCS iON Applied Industry Project

**Domain:** Cloud Computing and DevOps
## Project Screenshots

### CI/CD Pipeline – Successful Execution
![AWS CodePipeline successful execution](screenshots/pipeline-success.png)

### Application Home Page
![Flask application running on EC2](screenshots/application-home.png)

### Application Health Check
![Application health check](screenshots/health-check.png)
