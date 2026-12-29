# Infrastructure Automation & Enterprise Monitoring Portfolio

**Author:** Senior IT Systems & Infrastructure Engineer (20+ Years Experience)  
**Core Stack:** Ansible | Docker | Zabbix 7.0 | Linux (RHEL / Ubuntu) | Oracle Cloud (OCI)

---

## Overview

This repository demonstrates production-ready Infrastructure-as-Code (IaC) and automated observability workflows designed for hybrid on-premise and cloud Linux environments. Built around real-world NOC operations and resource-constrained production systems, these projects automate agent provisioning, configuration management, and containerized monitoring deployments.

---

## Repository Structure

```text
infra-automation-zabbix-portfolio/
├── ansible-zabbix-agent/       # Automated Zabbix Agent 2 deployment & configuration
│   ├── inventory.ini
│   └── deploy_zabbix_agent.yml
└── README.md
```

---

## Projects

### 1. Automated Zabbix Agent 2 Deployment (`ansible-zabbix-agent/`)
An idempotent Ansible playbook that eliminates manual server onboarding by automatically installing, configuring, and enabling **Zabbix Agent 2** on Ubuntu Linux hosts.

* **Key Capabilities:**
  * Configures the official Zabbix 7.0 repository and installs `zabbix-agent2`.
  * Dynamically sets `Server`, `ServerActive`, and `Hostname` parameters in `/etc/zabbix/zabbix_agent2.conf` from inventory variables.
  * Uses Ansible handlers to restart the service only when configuration files change.
  * Verified on Oracle Cloud Infrastructure (OCI) with a minimal memory footprint (~3.5 MB RAM).

* **Quick Start:**
  ```bash
  cd ansible-zabbix-agent
  ansible-playbook -i inventory.ini deploy_zabbix_agent.yml
  ```

---

## Roadmap & Upcoming Additions
* **Containerized Monitoring Stack (Docker Compose):** Memory-optimized Zabbix 7.0 Server, PostgreSQL 16, and Nginx web frontend configured for low-RAM cloud instances.
* **Automated Linux Security Hardening (Ansible):** SSH lockdown, firewall rules, and automated patching playbooks for RHEL and Ubuntu servers.
* **Two-Tier Cloud Architecture (OCI):** Secure VCN network segmentation with public reverse proxies and private database subnets.

---

## About the Author
Senior IT Systems and Infrastructure Professional with 20+ years of experience leading technical teams (6–10 engineers) and managing mission-critical Linux/Windows servers, enterprise databases (Oracle, PostgreSQL, MS SQL, MariaDB/MySQL), and 24/7 NOC monitoring environments.
