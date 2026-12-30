# Infrastructure Automation, Cloud Provisioning & Observability Portfolio

[![Infrastructure Code Quality CI](https://github.com)](https://github.com)

**Author:** Senior IT Systems & Infrastructure Lead (20+ Years Experience)  
**Core Stack:** Terraform | Ansible | Docker Compose | Zabbix 7.0 | PostgreSQL 15 | Linux (RHEL / Ubuntu) | Bash | GitHub Actions | Oracle Cloud (OCI)

---

## Overview

This repository demonstrates end-to-end Infrastructure-as-Code (IaC) provisioning, configuration management, automated security hardening, containerized observability, disaster-recovery backups, and CI/CD linting pipelines engineered for hybrid on-premise and cloud Linux environments. Every solution is validated via automated CI checks and verified on Oracle Cloud Infrastructure (OCI).

---

## Repository Structure

```text
infra-automation-zabbix-portfolio/
├── .github/workflows/          # Automated CI pipeline (yamllint, ansible-lint, ShellCheck, Terraform)
│   └── ci-lint.yml
├── terraform-oci-infra/        # Declarative OCI Virtual Cloud Network & firewall provisioning
│   └── main.tf
├── ansible-zabbix-agent/       # Automated Zabbix Agent 2 deployment & configuration
│   ├── inventory.ini
│   └── deploy_zabbix_agent.yml
├── docker-zabbix-stack/        # Memory-tuned Zabbix 7.0 + PostgreSQL 15 Docker stack
│   ├── docker-compose.yml
│   └── .env.example
├── ansible-linux-hardening/    # Baseline SSH, Fail2Ban & kernel security hardening
│   ├── inventory.ini
│   └── harden_linux.yml
├── backup-automation/          # Automated Docker PostgreSQL backup, verification & rotation
│   └── db_backup_rotate.sh
├── server-audit-tool/          # Executive Linux health & security audit report generator
│   └── server_audit.sh
├── .yamllint
└── README.md
```

---

## Completed Projects

### 1. Declarative Cloud Network & Security Provisioning (`terraform-oci-infra/`)
* **Objective:** Provision repeatable cloud networking and firewall rules as code on Oracle Cloud Infrastructure (OCI).
* **Highlights:** Defines a Virtual Cloud Network (VCN), Internet Gateway, and stateful Security Lists (`SSH`, `HTTP/HTTPS`, and `Zabbix 7.0`) using HashiCorp Terraform HCL, validated via `terraform fmt` and `terraform validate`.

### 2. Automated Zabbix Agent 2 Deployment (`ansible-zabbix-agent/`)
* **Objective:** Eliminate manual server onboarding with an idempotent Ansible playbook.
* **Highlights:** Configures official Zabbix 7.0 repositories, installs `zabbix-agent2`, dynamically injects `Server`, `ServerActive`, and `Hostname` parameters, and uses conditional handlers to restart services only when configuration files change.

### 3. Containerized Zabbix 7.0 & PostgreSQL Stack (`docker-zabbix-stack/`)
* **Objective:** Deploy a full enterprise monitoring server on a resource-constrained 1 GB RAM cloud VM alongside live web workloads.
* **Highlights:** Orchestrates Zabbix Server 7.0, PostgreSQL 15 Alpine, and Nginx Web UI over an isolated Docker bridge network with persistent volumes and tuned memory parameters (~186 MiB total steady-state footprint).

### 4. Automated Linux Security Hardening (`ansible-linux-hardening/`)
* **Objective:** Enforce repeatable security baselines across Linux servers without risking SSH lockout.
* **Highlights:** Disables root and password SSH authentication using `sshd -t` pre-validation, deploys `fail2ban` and `unattended-upgrades`, and hardens kernel network parameters (`sysctl` SYN cookies, reverse path filtering, and redirect protection).

### 5. Automated Database Backup & Retention Rotation (`backup-automation/`)
* **Objective:** Ensure reliable disaster recovery for containerized PostgreSQL databases with automated storage management.
* **Highlights:** Executes scheduled `pg_dump` exports from Docker containers, verifies archive integrity using `gzip -t`, logs audit trails, and enforces a 7-day retention cleanup policy via Cron.

### 6. CI/CD Infrastructure Validation Pipeline (`.github/workflows/ci-lint.yml`)
* **Objective:** Validate Infrastructure-as-Code quality automatically on every commit and pull request.
* **Highlights:** Uses GitHub Actions to run `yamllint`, `ansible-lint`, `shellcheck`, and `terraform validate` across all IaC templates, playbooks, Compose files, and Bash scripts.

### 7. Automated Server Health & Security Audit Tool (`server-audit-tool/`)
* **Objective:** Rapidly assess Linux server capacity, exposed ports, SSH posture, and monitoring readiness.
* **Highlights:** Zero-dependency Bash utility that inspects CPU load, memory/swap, disk usage, SSH hardening settings, Fail2Ban, and Zabbix Agent status to generate a structured Markdown executive report.

---

## About the Author
Senior IT Systems and Infrastructure Professional with 20+ years of experience leading technical teams (6–10 engineers) and managing mission-critical Linux/Windows servers, enterprise databases (Oracle, PostgreSQL, MS SQL, MariaDB/MySQL), and 24/7 NOC monitoring environments.
