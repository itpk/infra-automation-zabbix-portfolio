# Infrastructure Automation & Enterprise Monitoring Portfolio

**Author:** Senior IT Systems & Infrastructure Engineer (20+ Years Experience)  
**Core Stack:** Ansible | Docker Compose | Zabbix 7.0 | PostgreSQL 15 | Linux (RHEL / Ubuntu) | Oracle Cloud (OCI)

---

## Overview

This repository showcases production-ready Infrastructure-as-Code (IaC), automated security hardening, and containerized observability workflows engineered for hybrid on-premise and cloud Linux environments. All solutions are tested and verified on Oracle Cloud Infrastructure (OCI) with strict resource optimization.

---

## Repository Structure

```text
infra-automation-zabbix-portfolio/
├── ansible-zabbix-agent/       # Automated Zabbix Agent 2 deployment & configuration
│   ├── inventory.ini
│   └── deploy_zabbix_agent.yml
├── docker-zabbix-stack/        # Memory-tuned Zabbix 7.0 + PostgreSQL 15 Docker stack
│   ├── docker-compose.yml
│   └── .env.example
├── ansible-linux-hardening/    # Baseline SSH, Fail2Ban & kernel security hardening
│   ├── inventory.ini
│   └── harden_linux.yml
└── README.md
```

---

## Completed Projects

### 1. Automated Zabbix Agent 2 Deployment (`ansible-zabbix-agent/`)
* **Objective:** Eliminate manual server onboarding with an idempotent Ansible playbook.
* **Highlights:** Configures official Zabbix 7.0 repositories, installs `zabbix-agent2`, dynamically injects `Server`, `ServerActive`, and `Hostname` parameters, and uses conditional handlers to restart services only on configuration changes.

### 2. Containerized Zabbix 7.0 & PostgreSQL Stack (`docker-zabbix-stack/`)
* **Objective:** Deploy a full enterprise monitoring server on a resource-constrained 1 GB RAM cloud VM alongside live web workloads.
* **Highlights:** Orchestrates Zabbix Server 7.0, PostgreSQL 15 Alpine, and Nginx Web UI over an isolated Docker bridge network with persistent volumes and tuned memory parameters (~186 MiB total steady-state footprint).

### 3. Automated Linux Security Hardening (`ansible-linux-hardening/`)
* **Objective:** Enforce repeatable CIS-aligned security baselines across Linux servers without risking SSH lockout.
* **Highlights:** Disables root and password SSH authentication using `sshd -t` pre-validation, deploys `fail2ban` and `unattended-upgrades`, and hardens kernel network parameters (`sysctl` SYN cookies, reverse path filtering, and redirect protection).

---

## About the Author
Senior IT Systems and Infrastructure Professional with 20+ years of experience leading technical teams (6–10 engineers) and managing mission-critical Linux/Windows servers, enterprise databases (Oracle, PostgreSQL, MS SQL, MariaDB/MySQL), and 24/7 NOC monitoring environments.
