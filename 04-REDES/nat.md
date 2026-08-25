# Traducción de Direcciones de Red (NAT)

Dado que **NEXA Marketing & Consulting** utiliza el bloque de direcciones IP privadas `192.168.0.0/24` (RFC 1918) en su red interna, estas direcciones no son enrutables a través de Internet. Para permitir la salida al exterior, implementamos **NAT con Sobrecarga (PAT - Port Address Translation)** en el router principal.

## NAT / PAT (Overload)

PAT permite que todas las IPs de nuestra red interna compartan una única dirección IP pública provista por nuestro ISP, utilizando diferentes números de puerto origen.

## Interfaces Inside / Outside

- **Inside (Internas):** Todas las subinterfaces conectadas a las VLANs.
- **Outside (Externa):** La interfaz física conectada al ISP (por ejemplo, GigabitEthernet0/1).

## Configuración de NAT en Cisco IOS

### 1. Definir la Lista de Control de Acceso (ACL) para NAT
Primero, definimos qué IPs de origen tienen permitido ser traducidas (todas las VLANs excepto las no deseadas, o simplemente la red /24 completa si el enrutamiento interno lo permite).

```cisco
enable
configure terminal

! ACL estándar 1 para permitir la red local
access-list 1 permit 192.168.0.0 0.0.0.255
```

### 2. Configurar la Regla NAT
Asociar la ACL a la interfaz de salida aplicando `overload`.

```cisco
! (Suponiendo que g0/1 es la interfaz que va a Internet)
ip nat inside source list 1 interface GigabitEthernet0/1 overload
```

### 3. Asignar 'Inside' y 'Outside' a las interfaces
```cisco
! Interfaz de Internet (WAN)
interface GigabitEthernet0/1
 ip nat outside
 exit

! Subinterfaces LAN (Repetir para todas las subinterfaces activas)
interface GigabitEthernet0/0.10
 ip nat inside
 exit
interface GigabitEthernet0/0.20
 ip nat inside
 exit
interface GigabitEthernet0/0.30
 ip nat inside
 exit
! ... repetir para .40, .50, .60, .70, .80
```

## Port Forwarding (NAT Estático)

Si, por ejemplo, necesitamos que la plataforma de Tickets web alojada en **SRV01** (Puerto TCP 80) sea accesible desde el exterior, podemos crear una regla de NAT estática:

```cisco
ip nat inside source static tcp 192.168.0.19 80 interface GigabitEthernet0/1 80
```
*(Cualquier petición a la IP pública del router por el puerto 80 será redirigida a SRV01).*

## Verificación

```cisco
Router# show ip nat translations
Router# show ip nat statistics
```
