# Gestión de Servicios y Systemd

## 1. Comandos Básicos (systemctl)
- Iniciar un servicio: `sudo systemctl start ssh`
- Detener un servicio: `sudo systemctl stop ssh`
- Reiniciar un servicio: `sudo systemctl restart ssh`
- Habilitar en el arranque: `sudo systemctl enable ssh`
- Deshabilitar del arranque: `sudo systemctl disable ssh`
- Ver estado: `sudo systemctl status ssh`

## 2. Listar Servicios
```bash
systemctl list-units --type=service --state=running
```

## 3. Crear Servicio Personalizado
Ejemplo: `/etc/systemd/system/monitor-disk.service`
```ini
[Unit]
Description=Monitor de Espacio en Disco NEXA
After=network.target

[Service]
Type=oneshot
ExecStart=/usr/local/bin/monitor-disk.sh

[Install]
WantedBy=multi-user.target
```

## 4. Logs con Journalctl
- Ver logs de un servicio: `journalctl -u ssh`
- Ver los últimos 50 mensajes: `journalctl -n 50`
- Ver logs en tiempo real: `journalctl -f`

## 5. Cron Jobs
Para programar copias de seguridad:
`crontab -e`
```cron
# Ejecutar backup de MySQL todos los días a las 02:00 AM
0 2 * * * /opt/scripts/backup-mysql.sh
```
