# DevOps Capstone Project

## 1. Project Overview

The DevOps Capstone Project demonstrates an automated DevOps workflow for building, testing, deploying, and monitoring a Flask web application.

The project integrates CI/CD, containerization, orchestration, infrastructure as code, configuration management, monitoring, and centralized logging.

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| Python Flask | Web application |
| Docker | Containerization |
| Git and GitHub | Version control |
| Jenkins | CI/CD automation |
| Kubernetes | Container orchestration |
| Minikube | Local Kubernetes cluster |
| Terraform | Infrastructure provisioning |
| Ansible | Configuration management |
| Prometheus | Metrics monitoring |
| Grafana | Monitoring dashboards |
| Blackbox Exporter | HTTP endpoint monitoring |
| Loki | Centralized log storage |
| Promtail | Log collection |

## 3. Application Features

The Flask application provides:

- Homepage endpoint: `/`
- Health-check endpoint: `/health`
- JSON responses
- Application status and version information

## 4. Application Endpoints

| Endpoint | Description |
|---|---|
| `http://localhost:5051/` | Docker application |
| `http://localhost:5051/health` | Application health |
| `http://localhost:5052/` | Jenkins-deployed application |
| `http://localhost:5052/health` | Jenkins deployment health |
| `http://localhost:5053/health` | Terraform-managed application |

## 5. CI/CD Pipeline

Jenkins automates the following stages:

1. Environment Check
2. Install Dependencies
3. Run Unit Tests
4. Build Docker Image
5. Deploy Docker Container
6. Verify Deployment

## 6. Kubernetes Deployment

Kubernetes manages the application deployment.

Implemented features include:

- Deployment with two replicas
- NodePort service
- Readiness and liveness probes
- CPU and memory requests and limits
- Manual scaling
- Self-healing verification
- Metrics Server

## 7. Infrastructure as Code

### Terraform

Terraform provisions Docker infrastructure using the Docker provider.

### Ansible

Ansible automates local configuration-management tasks and demonstrates idempotent execution.

## 8. Monitoring

Prometheus collects monitoring metrics.

Grafana provides dashboards for:

- Application Health Status
- Application Response Time

Blackbox Exporter checks application HTTP availability.

## 9. Centralized Logging

The logging stack uses:

- Loki for log storage
- Promtail for log collection
- Grafana for log visualization

Example LogQL query:

```logql
{container="capstone-jenkins-app"}
```

## 10. Running the Project

Start the monitoring and logging services:

```bash
docker compose -f monitoring/docker-compose.yml up -d
```

Check running containers:

```bash
docker ps
```

Run unit tests:

```bash
python -m unittest discover -s tests -v
```

Validate Terraform:

```bash
terraform -chdir=terraform validate
```

Run Ansible:

```bash
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml
```

## 11. Monitoring URLs

| Service | URL |
|---|---|
| Jenkins | http://localhost:8080 |
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3000 |
| Blackbox Exporter | http://localhost:9115 |

## 12. Project Structure

```text
Devops-Capstoneproject/
├── app/
├── tests/
├── docker/
├── jenkins/
├── kubernetes/
├── terraform/
├── ansible/
├── monitoring/
├── logging/
├── docs/
├── screenshots/
├── logs/
├── Dockerfile
├── Jenkinsfile
├── requirements.txt
└── README.md
```

## 13. Project Outcome

The project demonstrates an integrated DevOps workflow covering application development, automated testing, CI/CD, container deployment, infrastructure provisioning, configuration management, monitoring, and centralized logging.

## 14. GitHub Repository

Repository: https://github.com/YASH-SINGH-1807/devops_capstone
