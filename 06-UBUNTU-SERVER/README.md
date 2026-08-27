# Ubuntu Server

Este directorio documenta la configuración del servidor Linux que aloja las aplicaciones, bases de datos y herramientas de contenedores de NEXA Marketing & Consulting.

## Rol en la Infraestructura
El servidor **SRV01** proporciona:
- **Entorno Docker**: Alojamiento de servicios mediante contenedores (MySQL, Adminer, Portainer).
- **Servicios Web/BD**: Base de datos para el sistema de tickets de IT.
- **Servidor de Archivos (Opcional/Samba)**: Para integrarse con AD si se requiere.
- **Seguridad**: Firewall UFW y acceso SSH seguro.

## Especificaciones
- **Sistema Operativo**: Ubuntu Server 22.04 LTS
- **Hostname**: SRV01
- **IP**: 192.168.0.18 (VLAN 70 Servidores)
