#!/usr/bin/env bash
set -euo pipefail

HOSTNAME_STR=$(hostname)
DATE_STR=$(date '+%Y-%m-%d %H:%M:%S %Z')
REPORT_FILE="audit_report_${HOSTNAME_STR}.md"

# Gather System Metrics
OS_INFO=$(grep PRETTY_NAME /etc/os-release | cut -d'"' -f2)
KERNEL_VER=$(uname -r)
UPTIME_STR=$(uptime -p)
LOAD_AVG=$(uptime | awk -F'load average:' '{print $2}' | xargs)
MEM_SUMMARY=$(free -h | awk '/^Mem:/ {print $3 " used / " $2 " total (" $7 " available)"}')
SWAP_SUMMARY=$(free -h | awk '/^Swap:/ {print $3 " used / " $2 " total"}')
DISK_ROOT=$(df -h / | awk 'NR==2 {print $3 " used / " $2 " total (" $5 " full)"}')

# Security Checks
ROOT_LOGIN=$(sshd -T 2>/dev/null | awk '/^permitrootlogin / {print $2}' || echo "unknown")
PASS_AUTH=$(sshd -T 2>/dev/null | awk '/^passwordauthentication / {print $2}' || echo "unknown")
FAIL2BAN_STATUS=$(systemctl is-active fail2ban 2>/dev/null || echo "inactive")
ZABBIX_STATUS=$(systemctl is-active zabbix-agent2 2>/dev/null || echo "inactive")
LISTENING_PORTS=$(ss -tuln | awk 'NR>1 {print $5}' | sort -u | tr '\n' ' ')

cat << EOF > "${REPORT_FILE}"
# Infrastructure Health & Security Audit Report
* **Host:** \`${HOSTNAME_STR}\`
* **Audit Timestamp:** ${DATE_STR}
* **OS / Kernel:** ${OS_INFO} (\`${KERNEL_VER}\`)
* **Uptime:** ${UPTIME_STR}

---

## 1. Resource & Capacity Summary

| Metric | Current Status |
| :--- | :--- |
| **CPU Load Average (1m, 5m, 15m)** | \`${LOAD_AVG}\` |
| **Memory Utilization** | ${MEM_SUMMARY} |
| **Swap Utilization** | ${SWAP_SUMMARY} |
| **Root Filesystem (\`/\`)** | ${DISK_ROOT} |

---

## 2. Security & Observability Baseline

| Control | Status | Recommendation |
| :--- | :--- | :--- |
| **SSH Root Login** | \`${ROOT_LOGIN}\` | Should be \`no\` |
| **SSH Password Auth** | \`${PASS_AUTH}\` | Should be \`no\` (SSH keys only) |
| **Intrusion Prevention (Fail2Ban)** | \`${FAIL2BAN_STATUS}\` | Should be \`active\` |
| **24/7 Monitoring (Zabbix Agent 2)** | \`${ZABBIX_STATUS}\` | Should be \`active\` |

---

## 3. Exposed Network Listeners
\`${LISTENING_PORTS}\`

---

## 4. Recommended Next Actions
1. Ensure off-server automated database and configuration backups are tested monthly.
2. Route Zabbix critical triggers (disk > 85%, service down, high load) to Telegram/Email alerts.
3. Review exposed ports and restrict administrative access via firewall security groups.
