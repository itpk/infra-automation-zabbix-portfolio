# Infrastructure Automation, Cloud Provisioning & AIOps Portfolio

[![Infrastructure Code Quality CI](https://github.com)](https://github.com)

**Author:** Senior IT Systems & Infrastructure Lead (20+ Years Experience)  
**Core Stack:** Terraform | Ansible | Docker Compose | Zabbix 7.0 | Python (FastAPI) | PostgreSQL 15 | Linux (RHEL / Ubuntu) | GitHub Actions | Oracle Cloud (OCI)

---

## Overview

This repository demonstrates end-to-end Infrastructure-as-Code (IaC) provisioning, configuration management, automated security hardening, containerized observability, disaster-recovery backups, CI/CD linting pipelines, and AI-driven incident diagnostics engineered for hybrid on-premise and cloud Linux environments.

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
├── aiops-zabbix-webhook/       # Python FastAPI AIOps incident analyzer & Telegram webhook
│   ├── app.py
│   └── requirements.txt
├── .yamllint
└── README.md
```

---

## Completed Projects

1. **Declarative Cloud Network & Security Provisioning (`terraform-oci-infra/`):** Provisions OCI Virtual Cloud Networks (VCN), Internet Gateways, and stateful firewall Security Lists using HashiCorp Terraform HCL.
2. **Automated Zabbix Agent 2 Deployment (`ansible-zabbix-agent/`):** Idempotent Ansible playbook configuring official Zabbix 7.0 repositories, agent parameters, and conditional service handlers.
3. **Containerized Zabbix 7.0 & PostgreSQL Stack (`docker-zabbix-stack/`):** Orchestrates Zabbix Server 7.0, PostgreSQL 15 Alpine, and Nginx Web UI within a ~186 MiB steady-state memory footprint on OCI.
4. **Automated Linux Security Hardening (`ansible-linux-hardening/`):** Enforces SSH root/password lockdown with `sshd -t` pre-validation, Fail2Ban intrusion prevention, unattended upgrades, and kernel `sysctl` hardening.
5. **Automated Database Backup & Retention Rotation (`backup-automation/`):** Scheduled Docker `pg_dump` exports with `gzip -t` integrity verification and 7-day retention cleanup via Cron.
6. **CI/CD Infrastructure Validation Pipeline (`.github/workflows/ci-lint.yml`):** Automated GitHub Actions workflow running `yamllint`, `ansible-lint`, `shellcheck`, and `terraform validate` on every push.
7. **Automated Server Health & Security Audit Tool (`server-audit-tool/`):** Zero-dependency Bash utility generating Markdown executive reports on capacity, exposed ports, SSH posture, and monitoring readiness.
8. **AIOps Zabbix Incident Analyzer & Telegram Webhook (`aiops-zabbix-webhook/`):** Lightweight Python FastAPI service that ingests Zabbix webhook alerts, performs AI root-cause diagnostics, and pushes incident briefs to Telegram.
