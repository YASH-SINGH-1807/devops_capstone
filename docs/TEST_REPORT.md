# DevOps Capstone – Test Report

## 1. Project Information

**Project:** DevOps Capstone Project  
**Application:** DevOps Automation Platform  
**Repository:** https://github.com/YASH-SINGH-1807/devops_capstone  
**Testing Environment:** Ubuntu on WSL, Docker Desktop, Minikube and Jenkins

## 2. Unit Testing

**Command:**

```bash
python -m unittest discover -s tests -v
```

**Previously recorded result:**

- `test_health_endpoint` – PASS
- `test_home_page` – PASS
- Total tests: 2
- Failures: 0

**Result:** PASS

## 3. Docker Testing

Verified the following containers:

- `capstone-app-v2`
- `capstone-jenkins-app`
- `capstone-terraform-app`

Health endpoints were checked:

- `http://localhost:5051/health`
- `http://localhost:5052/health`
- `http://localhost:5053/health`

**Result:** PASS – all three endpoints returned healthy responses.

## 4. Jenkins CI/CD Testing

Verified pipeline stages:

1. Environment Check
2. Install Dependencies
3. Run Unit Tests
4. Build Docker Image
5. Deploy Docker Container
6. Verify Deployment

**Result:** PASS – Jenkins console displayed `Finished: SUCCESS`.

## 5. Kubernetes Testing

Verified implementation of:

- Application deployment with two replicas
- Kubernetes service
- Readiness and liveness probes
- Resource requests and limits
- Scaling from two to three replicas and back
- Pod self-healing after deleting a pod

**Result:** Implemented and previously tested successfully.

## 6. Terraform Testing

Verified:

- Terraform initialization
- Configuration validation
- Execution planning
- Infrastructure deployment
- Terraform state listing

Previously recorded plan result:

`No changes. Your infrastructure matches the configuration.`

**Result:** PASS

## 7. Ansible Testing

Verified:

- Localhost connectivity
- Ansible playbook execution
- Python version check
- Directory creation
- Idempotency on a second playbook execution

Previously recorded results:

- First execution: `ok=5 changed=1 failed=0`
- Second execution: `ok=5 changed=0 failed=0`

**Result:** PASS

## 8. Monitoring Testing

Tools: Prometheus, Grafana and Blackbox Exporter.

Verified:

- Prometheus service running
- Prometheus targets showing UP
- Grafana connected to Prometheus
- Application Health Status panel
- Application Response Time panel

Prometheus query:

```promql
probe_success
```

Observed result: `1`

**Result:** PASS

## 9. Logging Testing

Tools: Loki, Promtail and Grafana.

Verified:

- Loki container running
- Promtail container running
- Loki connected to Grafana
- Application logs visible in Grafana Explore

LogQL query:

```logql
{container="capstone-jenkins-app"}
```

Observed application health-check requests returning HTTP 200.

**Result:** PASS

## 10. Overall Test Summary

| Component | Result |
|---|---|
| Unit Tests | PASS |
| Docker | PASS |
| Jenkins CI/CD | PASS |
| Kubernetes | Previously verified |
| Terraform | PASS |
| Ansible | PASS |
| Prometheus | PASS |
| Grafana | PASS |
| Loki and Promtail | PASS |

## 11. Conclusion

The DevOps Capstone Project demonstrates an integrated DevOps workflow involving automated testing, continuous integration and deployment, containerization, orchestration, infrastructure as code, configuration management, monitoring and centralized logging.

The documented tests and implementation checks indicate that the major project components were successfully implemented and verified.

