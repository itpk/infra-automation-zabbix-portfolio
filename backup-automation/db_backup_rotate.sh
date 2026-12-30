#!/usr/bin/env bash
set -euo pipefail

# Configuration
BACKUP_ROOT="/var/backups/enterprise-db"
RETENTION_DAYS=7
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="/var/log/db_backup.log"

# Docker PostgreSQL settings
PG_CONTAINER="zabbix-postgres"
PG_USER="zabbix"
PG_DB="zabbix"

mkdir -p "${BACKUP_ROOT}/postgres" "${BACKUP_ROOT}/archive"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "${LOG_FILE}"
}

log "=== Starting Automated Database Backup ==="

# 1. Dump PostgreSQL from Docker Container
PG_FILE="${BACKUP_ROOT}/postgres/${PG_DB}_${TIMESTAMP}.sql.gz"
if docker ps --format '{{.Names}}' | grep -q "^${PG_CONTAINER}$"; then
    docker exec -t "${PG_CONTAINER}" pg_dump -U "${PG_USER}" "${PG_DB}" | gzip > "${PG_FILE}"
    
    # Verify archive integrity
    if gzip -t "${PG_FILE}"; then
        SIZE=$(du -h "${PG_FILE}" | cut -f1)
        log "SUCCESS: PostgreSQL backup verified (${PG_FILE}, Size: ${SIZE})"
    else
        log "ERROR: PostgreSQL backup archive corrupted (${PG_FILE})"
        exit 1
    fi
else
    log "WARNING: Container ${PG_CONTAINER} not running, skipping PostgreSQL dump."
fi

# 2. Enforce Retention Policy (Delete backups older than RETENTION_DAYS)
DELETED_COUNT=$(find "${BACKUP_ROOT}" -type f -name "*.sql.gz" -mtime +${RETENTION_DAYS} -print -delete | wc -l)
log "CLEANUP: Removed ${DELETED_COUNT} backup(s) older than ${RETENTION_DAYS} days."

log "=== Backup Job Completed Successfully ==="
