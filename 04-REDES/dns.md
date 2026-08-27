# Servidor DNS (Domain Name System)

La resolución de nombres en la infraestructura de **NEXA Marketing & Consulting** está centralizada en nuestro Controlador de Dominio (DC01).

## DC01 como Servidor DNS Primario

- **IP:** `192.168.0.18`
- **Rol:** AD DS + DNS (Integrado en Active Directory).

Al integrar el DNS con Active Directory, obtenemos replicación segura y registro dinámico automático de todos los clientes (los PCs que inician sesión en el dominio y reciben DHCP, informan su IP al DNS de forma dinámica).

## Zonas DNS

### Zona de Búsqueda Directa (Forward Lookup Zone)
Convierte nombres FQDN a direcciones IP.
- **Nombre de la zona:** `nexa.local`
- **Registros Estáticos (A):**
  - `dc01.nexa.local` → `192.168.0.18`
  - `srv01.nexa.local` → `192.168.0.19`
  - `tickets.nexa.local` → `192.168.0.19` (CNAME hacia SRV01 para la plataforma de tickets de IT).

### Zona de Búsqueda Inversa (Reverse Lookup Zone)
Convierte direcciones IP en nombres de dominio (PTR records). 
- **Zona configurada:** Para la red `192.168.0.x`.
- **Registros PTR:** Apuntando desde `.18` a `dc01.nexa.local`.

## Configuración del Cliente

La asignación a los clientes se realiza de manera centralizada a través del servidor DHCP. Al conectar un PC en las VLANs corporativas, recibe `192.168.0.18` como su servidor DNS preferido.

## External DNS Forwarding (Reenviadores)

Para que los equipos internos puedan navegar por Internet y resolver nombres como `www.google.com`, el servidor DC01 tiene configurados los **Reenviadores DNS (Forwarders)** apuntando a:
- Primario: `8.8.8.8` (Google)
- Secundario: `1.1.1.1` (Cloudflare)

Si DC01 no conoce la respuesta (no está en `nexa.local`), enviará la petición a estos servidores externos en nombre del cliente.

## Pruebas (Troubleshooting)

Desde el PC de un usuario (ej. PC-IT01), usar comandos de consola:

```cmd
C:\> nslookup srv01.nexa.local
Servidor:  dc01.nexa.local
Address:  192.168.0.18

Respuesta no autoritativa:
Nombre:    srv01.nexa.local
Address:  192.168.0.19

C:\> ping tickets.nexa.local
```
