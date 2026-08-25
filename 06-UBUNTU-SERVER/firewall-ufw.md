# Configuración Firewall UFW

## 1. Habilitar UFW y Políticas por Defecto
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

## 2. Reglas de Acceso
- Permitir SSH en el puerto personalizado:
  ```bash
  sudo ufw allow 2222/tcp
  ```
- Permitir HTTP/HTTPS:
  ```bash
  sudo ufw allow 80/tcp
  sudo ufw allow 443/tcp
  ```
- Permitir MySQL (3306) solo desde la VLAN 70 (192.168.0.16/28):
  ```bash
  sudo ufw allow from 192.168.0.16/28 to any port 3306
  ```
- Permitir ICMP (Ping):
  *UFW permite pings por defecto. Para verificar o modificar, se revisa `/etc/ufw/before.rules`.*

## 3. Activar y Verificar
```bash
sudo ufw enable
sudo ufw status verbose
```
