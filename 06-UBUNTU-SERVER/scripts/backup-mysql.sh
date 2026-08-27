#!/bin/bash
# Script de Backup para MySQL
# NEXA IT Infrastructure

# Variables de configuración
DB_USER="root"
DB_PASS="NexaR00t2024!"
DB_NAME="nexa_tickets"
BACKUP_DIR="/backups/mysql"
DATE=$(date +"%Y%m%d_%H%M%S")
FILE_NAME="nexa_tickets_${DATE}.sql.gz"
LOG_FILE="/var/log/nexa-backup.log"
RETENTION_DAYS=7

# Escribir en log
echo "[$(date +"%Y-%m-%d %H:%M:%S")] Iniciando backup de base de datos MySQL..." >> $LOG_FILE

# Crear directorio si no existe
mkdir -p $BACKUP_DIR

# Ejecutar mysqldump (Docker exec si MySQL está en contenedor)
# Nota: Adaptar comando según despliegue
docker exec nexa-mysql mysqldump -u$DB_USER -p$DB_PASS $DB_NAME | gzip > $BACKUP_DIR/$FILE_NAME

# Verificar si fue exitoso
if [ $? -eq 0 ]; then
    echo "[$(date +"%Y-%m-%d %H:%M:%S")] Backup completado con éxito: $FILE_NAME" >> $LOG_FILE
else
    echo "[$(date +"%Y-%m-%d %H:%M:%S")] ERROR: Fallo al realizar el backup" >> $LOG_FILE
    exit 1
fi

# Rotación de backups antiguos (Mantener últimos 7 días)
echo "[$(date +"%Y-%m-%d %H:%M:%S")] Limpiando backups antiguos (> $RETENTION_DAYS días)..." >> $LOG_FILE
find $BACKUP_DIR -name "*.sql.gz" -type f -mtime +$RETENTION_DAYS -exec rm -f {} \;

echo "[$(date +"%Y-%m-%d %H:%M:%S")] Proceso de backup finalizado." >> $LOG_FILE
