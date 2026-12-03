# DevOps Automation Project

**Satbayev University | Group 7 | 2026**

## Project Description

Automated Linux server configuration and application deployment using modern DevOps technologies.

The project implements Infrastructure as Code (IaC), containerization, continuous integration, continuous deployment, and infrastructure monitoring.

## Project Objectives

- Automate Linux server configuration using Ansible.
- Reduce manual configuration and human errors.
- Ensure infrastructure reproducibility.
- Implement automated application testing and deployment.
- Monitor server resources in real time.
- Compare manual and automated server configuration.

## Technologies

- VirtualBox
- Ubuntu Desktop 26.04
- Ubuntu Server 24.04 LTS
- Ansible
- SSH
- Docker
- Docker Compose
- Nginx
- Git and GitHub
- GitHub Actions
- Self-hosted Runner
- GitHub Secrets
- Prometheus
- Node Exporter
- Grafana

## Infrastructure

| Component | Control Node | Managed Node |
|---|---|---|
| Hostname | DevOps-14 | devops-server |
| OS | Ubuntu Desktop | Ubuntu Server |
| IP address | 192.168.56.105 | 192.168.56.106 |
| Role | Automation and CI/CD | Application and monitoring |

## Project Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Validate]
    D --> E[Build and Test]
    E --> F[Deploy]
    F --> G[Self-hosted Runner]
    G --> H[Ansible Control Node]
    H -->|SSH| I[Ubuntu Managed Server]
    I --> J[Docker Compose]
    J --> K[Nginx Web Application]
    J --> L[Prometheus]
    J --> M[Node Exporter]
    J --> N[Grafana]
    M -->|System Metrics| L
    L -->|Metrics| N
```

## Project Structure

```text
devops-project/
├── .github/
│   └── workflows/
│       └── ci.yml
├── files/
│   └── index.html
├── monitoring/
│   ├── docker-compose.yml
│   └── prometheus.yml
├── Dockerfile
├── docker-compose.yml
├── inventory.ini
├── playbook.yml
├── deploy.yml
├── monitoring.yml
└── README.md
```

## Ansible Automation

- Package cache update
- Automatic user creation
- Software installation
- Service configuration
- Remote server management
- Application deployment
- Idempotency verification of the original playbook

## Docker Containerization

- Automated Docker installation
- Docker image creation
- Nginx container deployment
- Docker Compose configuration
- Automatic container restart policy
- HTTP availability verification

## CI/CD Pipeline

The pipeline consists of three stages:

1. Validate - Ansible syntax and configuration validation.
2. Build-test - Docker image building and application testing.
3. Deploy - Automated remote application and monitoring deployment.

The validate and build-test stages run on GitHub-hosted runners.
The deploy stage runs on the local self-hosted runner DevOps-14.

## Infrastructure Monitoring

Prometheus collects system metrics.
Node Exporter exposes Linux server metrics.
Grafana visualizes infrastructure performance.

The monitoring dashboard displays:

- CPU utilization
- Memory utilization
- Disk usage
- Network traffic
- Swap usage
- System uptime

## Running the Project

### Original Ansible configuration

```bash
ansible-playbook -i inventory.ini playbook.yml -K --limit remote-server
```

### Application deployment

```bash
ansible-playbook -i inventory.ini deploy.yml -K
```

### Monitoring deployment

```bash
ansible-playbook -i inventory.ini monitoring.yml -K
```

### Start the self-hosted runner

```bash
cd ~/actions-runner
./run.sh
```

## Service Endpoints

Available within the laboratory network:

| Service | URL |
|---|---|
| Web Application | http://192.168.56.106:8080 |
| Prometheus | http://192.168.56.106:9090 |
| Grafana | http://192.168.56.106:3000 |
| Node Exporter | http://192.168.56.106:9100/metrics |

## Security

- SSH key-based authentication
- Private GitHub repository
- GitHub Secrets
- Restricted repository access
- Read-only GITHUB_TOKEN permissions
- Local self-hosted runner

Required GitHub Actions secret:

`ANSIBLE_BECOME_PASSWORD`

Passwords, private SSH keys, and access tokens must not be committed to the repository.

## Experimental Results

### Original Ansible Playbook

| Execution | OK | Changed | Failed |
|---|---:|---:|---:|
| First run | 6 | 4 | 0 |
| Second run | 6 | 0 | 0 |

The second execution demonstrated idempotency of the original playbook.

### Automated Deployment

| Component | OK | Changed | Failed |
|---|---:|---:|---:|
| Application deployment | 14 | 2 | 0 |
| Monitoring deployment | 9 | 1 | 0 |

### CI/CD Pipeline Results

| Stage | Duration | Status |
|---|---|---|
| Validate | 14 seconds | Success |
| Build-test | 11 seconds | Success |
| Deploy | 12 minutes 38 seconds | Success |
| Total pipeline | 13 minutes 15 seconds | Success |

### Service Verification

| Component | Result |
|---|---|
| Web Application | HTTP 200 OK |
| Prometheus | Server is Ready |
| Grafana | HTTP 200 / Database OK |
| Prometheus Targets | UP |
| CI/CD Pipeline | Success |

## Current Limitations

- Deployment performance depends on virtual machine resources and network connectivity.
- The self-hosted runner and managed server must be available during deployment.
- The infrastructure is designed for a local laboratory environment.
- The CI/CD workflow is currently configured for the full-devops branch.
- Full deployment idempotency requires further verification.
- Manual and automated configuration timing results require separate experimental analysis.

## Conclusion

The project demonstrates a complete educational DevOps workflow, from automated Linux server configuration to containerized application deployment and infrastructure monitoring.

The implemented solution improves infrastructure reproducibility, reduces manual operations, and enables automated verification of application availability.

---

**Satbayev University - Group 7 - 2026**
