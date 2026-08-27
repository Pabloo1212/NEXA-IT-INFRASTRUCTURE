# Configuración de SSH

## 1. Instalación
Si no se instaló durante el setup:
```bash
sudo apt update
sudo apt install openssh-server
```

## 2. Configuración (sshd_config)
Editar el archivo `/etc/ssh/sshd_config`:
```ini
Port 2222
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
```
Reiniciar el servicio:
```bash
sudo systemctl restart ssh
```

## 3. Generación de Claves SSH
En la máquina cliente (Ej. PC de IT):
```bash
ssh-keygen -t ed25519 -C "david.lopez@nexa.local"
```

## 4. Copiar Clave Pública
```bash
ssh-copy-id -p 2222 david.lopez@192.168.0.18
```

## 5. Archivo ssh config del Cliente
En `~/.ssh/config` del cliente:
```ini
Host srv01
    HostName 192.168.0.18
    User david.lopez
    Port 2222
    IdentityFile ~/.ssh/id_ed25519
```
Prueba: `ssh srv01`
