# Logging and Centralized Log Monitoring

## 1. Overview

The DevOps Capstone project uses Grafana Loki and Promtail for centralized application log monitoring.

The logging stack collects Docker container logs and makes them searchable through Grafana.

## 2. Tools Used

- **Grafana Loki:** Stores and indexes application logs.
- **Promtail:** Collects Docker container logs and forwards them to Loki.
- **Grafana:** Provides a graphical interface for viewing and searching logs.
- **Docker Compose:** Runs the logging services.

## 3. Architecture

Application Docker Container → Promtail → Loki → Grafana

## 4. Configuration Files

| File | Purpose |
|---|---|
| `logging/loki-config.yml` | Loki server configuration |
| `logging/promtail-config.yml` | Promtail log collection configuration |
| `monitoring/docker-compose.yml` | Defines the monitoring and logging services |

## 5. Services and Ports

| Service | Port |
|---|---:|
| Loki | 3100 |
| Grafana | 3000 |
| Prometheus | 9090 |
| Promtail | 9080 |
| Blackbox Exporter | 9115 |

## 6. Starting the Logging Stack

Run:

```bash
docker compose -f monitoring/docker-compose.yml up -d loki promtail
```

## 7. Verification

Check running containers:

```bash
docker ps
```

Check Loki health:

```bash
curl http://localhost:3100/ready
```

Check Promtail logs:

```bash
docker logs --tail 20 capstone-promtail
```

## 8. Grafana Configuration

Open Grafana:

http://localhost:3000

Add Loki as a data source using:

```text
http://loki:3100
```

Save and test the connection.

## 9. Viewing Application Logs

Open Grafana → Explore → Loki.

Use this LogQL query:

```logql
{container="capstone-jenkins-app"}
```

Application HTTP requests and health-check responses can then be viewed in Grafana.

## 10. Implementation Result

The logging implementation was verified successfully:

- Loki container running.
- Promtail container running.
- Loki connected successfully to Grafana.
- Application logs visible in Grafana Explore.
- Docker application health-check requests recorded with HTTP 200 responses.

## 11. Conclusion

Centralized logging was implemented using Grafana Loki and Promtail. Application logs can now be collected, stored, searched, and monitored through Grafana.
