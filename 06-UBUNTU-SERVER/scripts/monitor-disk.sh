#!/bin/bash
# Script de Monitorización de Disco
# NEXA IT Infrastructure

LOG_FILE="/var/log/nexa-disk-monitor.log"
CRITICAL=90
WARNING=80

echo "[$(date)] Verificando espacio en disco..." >> $LOG_FILE

# Iterar sobre las particiones (excluyendo loops y tmpfs)
df -H | grep -vE '^Filesystem|tmpfs|cdrom|loop' | awk '{ print $5 " " $1 }' | while read output;
do
  usage=$(echo $output | awk '{ print $1}' | cut -d'%' -f1  )
  partition=$(echo $output | awk '{ print $2 }' )
  
  if [ $usage -ge $CRITICAL ]; then
    echo "ALERTA CRÍTICA: Partición $partition al $usage%" >> $LOG_FILE
    echo "Los 10 archivos más grandes en / :" >> $LOG_FILE
    find / -type f -printf '%s %p\n' 2>/dev/null | sort -nr | head -10 | numfmt --to=iec >> $LOG_FILE
  elif [ $usage -ge $WARNING ]; then
    echo "ADVERTENCIA: Partición $partition al $usage%" >> $LOG_FILE
  fi
done
