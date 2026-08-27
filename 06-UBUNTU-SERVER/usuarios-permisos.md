# Usuarios y Permisos en Linux

## 1. Creación de Usuarios y Grupos
```bash
sudo groupadd it_admins
sudo groupadd developers

sudo useradd -m -s /bin/bash -g it_admins david.lopez
sudo useradd -m -s /bin/bash -g it_admins alejandro.ruiz

sudo passwd david.lopez
sudo passwd alejandro.ruiz
```

## 2. Privilegios (Sudoers)
- `david.lopez` (sudoer sin contraseña para todo):
  ```bash
  echo "david.lopez ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/david
  ```
- `alejandro.ruiz` (admin limitado, p.ej. reiniciar servicios):
  ```bash
  echo "alejandro.ruiz ALL=(ALL) /bin/systemctl restart *" | sudo tee /etc/sudoers.d/alejandro
  ```

## 3. Permisos Especiales
- **SUID**: Permite ejecutar un archivo con los permisos del propietario.
  `chmod u+s archivo`
- **SGID**: Archivos nuevos heredan el grupo del directorio.
  `chmod g+s /directorio_compartido`
- **Sticky Bit**: Solo el propietario puede borrar sus archivos en un directorio común.
  `chmod +t /tmp`

## 4. ACLs (Listas de Control de Acceso)
Instalar: `sudo apt install acl`
- Dar acceso específico a un usuario sobre un archivo:
  ```bash
  setfacl -m u:alejandro.ruiz:rw /var/log/app.log
  ```
- Ver ACL:
  ```bash
  getfacl /var/log/app.log
  ```

## 5. Archivos clave
- `/etc/passwd`: Lista de usuarios, UID, GID y shell.
- `/etc/shadow`: Hash de las contraseñas.
- `/etc/group`: Grupos del sistema.
