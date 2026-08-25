# Guía de Instalación de Ubuntu Server

## 1. Configuración de la Máquina Virtual
- **Memoria RAM**: 2 GB (2048 MB)
- **Disco Duro**: 40 GB
- **Adaptador de Red**: Red Interna (VLAN 70 - Servidores)

## 2. Instalación de Ubuntu Server 22.04 LTS
1. Iniciar con la ISO de Ubuntu Server.
2. Seleccionar el idioma y teclado.
3. Elegir instalación de *Ubuntu Server*.
4. Configurar la interfaz de red (IP estática).

## 3. Configuración de IP Estática
- **IP**: 192.168.0.18/28
- **Gateway**: 192.168.0.17 (Temporal) o IP del Router
- **DNS**: 192.168.0.17 (DC01)
- **Hostname**: SRV01

## 4. Particionado (LVM)
- `/boot`: 500 MB (ext4)
- `/`: 15 GB (ext4)
- `/var`: 10 GB (ext4)
- `/home`: 5 GB (ext4)
- `swap`: 2 GB
- `/backups`: Resto del espacio libre (ext4)

5. Crear el usuario administrador inicial y habilitar OpenSSH Server.
