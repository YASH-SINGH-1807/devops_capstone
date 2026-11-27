# DevOps Capstone Project Documentation

## 1. Project Overview

The **DevOps Capstone Project** demonstrates an end-to-end DevOps automation platform. It combines application development, containerization, continuous integration and continuous deployment (CI/CD), Kubernetes orchestration, infrastructure as code, configuration management, monitoring, and centralized logging.

The project uses a Python Flask application and automates its build, deployment, monitoring, and logging processes.

**GitHub Repository:**  
https://github.com/YASH-SINGH-1807/devops_capstone

## 2. Project Objectives

- Develop a simple web application using Python Flask.
- Containerize the application using Docker.
- Automate build and deployment using Jenkins.
- Deploy and manage application replicas using Kubernetes.
- Provision infrastructure using Terraform.
- Automate configuration management using Ansible.
- Monitor application health and performance using Prometheus and Grafana.
- Collect and visualize application logs using Loki and Promtail.
- Maintain project code and documentation in GitHub.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Application development |
| Flask | Web framework |
| Docker | Containerization |
| Jenkins | CI/CD automation |
| Kubernetes | Container orchestration |
| Minikube | Local Kubernetes cluster |
| Terraform | Infrastructure as Code |
| Ansible | Configuration management |
| Prometheus | Metrics monitoring |
| Grafana | Monitoring dashboards |
| Blackbox Exporter | Application endpoint monitoring |
| Loki | Log aggregation |
| Promtail | Log collection |
| Git and GitHub | Version control |
| Ubuntu on WSL | Development environment |

## 4. Project Directory Structure

```text
Devops-Capstoneproject/
│
├── app/
│   └── app.py
│
├── tests/
│   └── test_app.py
│
├── docker/
│
├── jenkins/
│
├── kubernetes/
│   ├── deployment.yaml
│   └── service.yaml
│
├── terraform/
│   └── main.tf
│
├── ansible/
│   ├── inventory.ini
│   └── playbook.yml
│
├── monitoring/
│   ├── prometheus.yml
│   └── docker-compose.yml
│
├── logging/
│   ├── loki-config.yml
│   └── promtail-config.yml
│
├── docs/
│   ├── PROJECT_DOCUMENTATION.md
│   ├── TEST_REPORT.md
│   └── SUBMISSION_CHECKLIST.md
│
├── screenshots/
│
├── Dockerfile
├── requirements.txt
├── Jenkinsfile
├── README.md
└── .gitignore
```

## 5. Application Development

The application is developed using Python Flask.

It provides two main endpoints:

### Homepage

**URL:** `http://localhost:5052/`

Returns application information and its current status.

Example response:

```json
{
  "project": "DevOps Capstone",
  "application": "DevOps Automation Platform",
  "status": "running",
  "version": "2.0"
}
```

### Health Check

**URL:** `http://localhost:5052/health`

Returns the health status and timestamp.

Example response:

```json
{
  "status": "healthy",
  "timestamp": "2026-11-26T00:00:00+00:00"
}
```

The timestamp is generated dynamically.

## 6. Docker Containerization

The Flask application is packaged into a Docker image.

**Docker image:**

`devops-capstone-jenkins:latest`

Docker is used to provide a consistent application environment and simplify deployment.

The Jenkins-managed application container is:

`capstone-jenkins-app`

The application is exposed on port `5052`.

Other application instances were also created during the project for testing and infrastructure provisioning.

## 7. Jenkins CI/CD Pipeline

Jenkins automates the application build, testing, and deployment process.

The pipeline includes the following stages:

1. **Environment Check** – Checks the required environment.
2. **Install Dependencies** – Installs Python application dependencies.
3. **Run Unit Tests** – Executes application unit tests.
4. **Build Docker Image** – Builds the application Docker image.
5. **Deploy Docker Container** – Deploys the application container.
6. **Verify Deployment** – Checks the deployed application's health endpoint.

The Jenkins pipeline was executed successfully, with the build showing:

`Finished: SUCCESS`

## 8. Kubernetes Deployment

The application is deployed to a local Kubernetes cluster using Minikube.

Kubernetes resources include:

- Deployment
- Service
- Two application replicas
- Readiness probe
- Liveness probe
- CPU and memory requests and limits

The Kubernetes Service uses NodePort `30080`.

### Kubernetes Operations Tested

- Deployment creation
- Application pod status verification
- Service creation
- Application access using port forwarding
- Scaling replicas from two to three and back to two
- Self-healing by deleting a pod and observing Kubernetes create a replacement
- Resource monitoring using Metrics Server

The application health endpoint was tested through port forwarding.

## 9. Terraform Infrastructure as Code

Terraform is used to provision Docker infrastructure.

The Terraform configuration:

- Defines the Docker provider.
- Uses the application Docker image.
- Creates a Docker container.
- Maps container port `5000` to host port `5053`.

**Terraform-managed container:**

`capstone-terraform-app`

Terraform commands used:

```bash
terraform -chdir=terraform init
terraform -chdir=terraform validate
terraform -chdir=terraform plan
terraform -chdir=terraform apply
terraform -chdir=terraform state list
```

Terraform initialization, validation, planning, and application were completed successfully.

A subsequent plan reported no changes when the infrastructure matched the configuration.

## 10. Ansible Configuration Management

Ansible is used to demonstrate configuration management and automation on the local Ubuntu environment.

The Ansible inventory defines localhost as the target.

The playbook performs the following tasks:

- Displays a success message.
- Checks the Python version.
- Displays the Python version.
- Creates a DevOps project directory.

Ansible was executed successfully.

A second playbook execution reported no additional changes, demonstrating idempotency.

## 11. Monitoring with Prometheus and Grafana

Prometheus is used to collect monitoring metrics.

Blackbox Exporter checks the application's health endpoint.

Grafana is used to visualize monitoring data through a dashboard named:

**DevOps Capstone Monitoring**

The dashboard contains:

### Application Health Status

Uses the Prometheus query:

```promql
probe_success
```

A value of `1` indicates that the endpoint probe succeeded.

### Application Response Time

Uses the Prometheus query:

```promql
probe_duration_seconds
```

This panel displays the response time of the application health endpoint.

Prometheus targets were verified as UP.

## 12. Centralized Logging with Loki and Promtail

Loki and Promtail are used for centralized application log collection and visualization.

### Loki

Loki receives and stores log data.

### Promtail

Promtail collects Docker container logs and forwards them to Loki.

### Grafana Integration

Loki was added as a Grafana data source using:

`http://loki:3100`

The following LogQL query was used in Grafana Explore:

```logql
{container="capstone-jenkins-app"}
```

Application log entries, including successful health endpoint requests, were visible in Grafana Explore.

## 13. Testing and Verification

The application includes two unit tests:

- Homepage endpoint test.
- Health endpoint test.

The tests were executed using:

```bash
python -m unittest discover -s tests -v
```

Both tests passed successfully.

Additional verification included:

- Docker container status checks.
- Application health endpoint checks.
- Jenkins pipeline execution.
- Kubernetes deployment and service checks.
- Terraform validation and infrastructure plan.
- Ansible connectivity and playbook execution.
- Prometheus target status checks.
- Grafana dashboard verification.
- Loki log collection verification.

Refer to `docs/TEST_REPORT.md` for the test results.

## 14. Application URLs

| Component | URL |
|---|---|
| Jenkins | http://localhost:8080 |
| Application instance 1 | http://localhost:5051 |
| Jenkins-managed application | http://localhost:5052 |
| Terraform-managed application | http://localhost:5053 |
| Kubernetes port-forward | http://localhost:8081 |
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3000 |
| Blackbox Exporter | http://localhost:9115 |
| Loki | http://localhost:3100 |

The Kubernetes port-forward URL works while the port-forward command is running.

## 15. Important Commands

### Docker

```bash
docker ps
docker images
docker logs capstone-jenkins-app
```

### Jenkins

Run the `capstone` job from the Jenkins dashboard and inspect its console output.

### Kubernetes

```bash
kubectl get nodes
kubectl get deployments
kubectl get pods
kubectl get services
kubectl top nodes
kubectl top pods
```

### Terraform

```bash
terraform -chdir=terraform validate
terraform -chdir=terraform plan
terraform -chdir=terraform state list
```

### Ansible

```bash
ansible localhost -i localhost, -m ping -c local

ansible-playbook -i ansible/inventory.ini ansible/playbook.yml
```

### Monitoring and Logging

```bash
docker compose -f monitoring/docker-compose.yml ps
docker compose -f monitoring/docker-compose.yml logs
```

## 16. Conclusion

The DevOps Capstone Project demonstrates an integrated DevOps workflow using commonly used industry tools.

The project covers application development, Docker containerization, Jenkins CI/CD, Kubernetes deployment, Terraform infrastructure provisioning, Ansible configuration management, Prometheus monitoring, Grafana visualization, and centralized logging with Loki and Promtail.

The successful execution of the major components demonstrates practical experience with DevOps automation, deployment, infrastructure management, monitoring, and troubleshooting.

## 17. Project Repository

GitHub Repository:

https://github.com/YASH-SINGH-1807/devops_capstone

**Project:** DevOps Capstone  
**Application:** DevOps Automation Platform  
**Version:** 2.0
