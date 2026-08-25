# Configuración DHCP

El protocolo DHCP (Dynamic Host Configuration Protocol) se encargará de asignar direcciones IP, máscaras de subred, puerta de enlace predeterminada y el servidor DNS automáticamente a los equipos cliente (PCs) de la red, reduciendo el esfuerzo de configuración manual.

El **Router Principal** actuará como servidor DHCP para todas las VLANs, excepto para Servidores (que usan IP fija).

## Direcciones Excluidas

Es crucial excluir las direcciones IP de los *Default Gateways* (la .1, .17, .33, etc.) y cualquier IP estática asignada (como el DC01 en `.18` y el SRV01 en `.19`) de los pools de DHCP para evitar conflictos de IP.

```cisco
enable
configure terminal

! Exclusiones (Gateways y Servidores)
ip dhcp excluded-address 192.168.0.1      ! Gateway VLAN 80
ip dhcp excluded-address 192.168.0.17     ! Gateway VLAN 70
ip dhcp excluded-address 192.168.0.18 192.168.0.20 ! Servidores VLAN 70
ip dhcp excluded-address 192.168.0.33     ! Gateway VLAN 30
ip dhcp excluded-address 192.168.0.49     ! Gateway VLAN 40
ip dhcp excluded-address 192.168.0.57     ! Gateway VLAN 50
ip dhcp excluded-address 192.168.0.65     ! Gateway VLAN 10
ip dhcp excluded-address 192.168.0.69     ! Gateway VLAN 20
ip dhcp excluded-address 192.168.0.73     ! Gateway VLAN 60
```

## Pools DHCP por VLAN

El servidor DNS para toda la red interna será **DC01** (`192.168.0.18`).

```cisco
! Pool VLAN 80 - Invitados
ip dhcp pool POOL_INVITADOS
 network 192.168.0.0 255.255.255.240
 default-router 192.168.0.1
 dns-server 8.8.8.8  ! Invitados no necesitan DNS interno

! Pool VLAN 30 - Marketing
ip dhcp pool POOL_MARKETING
 network 192.168.0.32 255.255.255.240
 default-router 192.168.0.33
 dns-server 192.168.0.18
 lease 8

! Pool VLAN 40 - Contabilidad
ip dhcp pool POOL_CONTABILIDAD
 network 192.168.0.48 255.255.255.248
 default-router 192.168.0.49
 dns-server 192.168.0.18

! Pool VLAN 50 - IT
ip dhcp pool POOL_IT
 network 192.168.0.56 255.255.255.248
 default-router 192.168.0.57
 dns-server 192.168.0.18

! Pool VLAN 10 - Direccion
ip dhcp pool POOL_DIRECCION
 network 192.168.0.64 255.255.255.252
 default-router 192.168.0.65
 dns-server 192.168.0.18

! Pool VLAN 20 - Recepcion
ip dhcp pool POOL_RECEPCION
 network 192.168.0.68 255.255.255.252
 default-router 192.168.0.69
 dns-server 192.168.0.18

! Pool VLAN 60 - RRHH
ip dhcp pool POOL_RRHH
 network 192.168.0.72 255.255.255.252
 default-router 192.168.0.73
 dns-server 192.168.0.18
```

## DHCP Relay (ip helper-address)

Dado que en nuestra topología el Router principal genera los pools DHCP (y las interfaces del router están conectadas localmente a cada subred mediante *Router-on-a-stick*), las peticiones DHCP Broadcast llegan directamente a la subinterfaz. **No es necesario el comando `ip helper-address`**. 

*Si el DHCP Server estuviese alojado en el Windows Server (DC01), entonces sí tendríamos que configurar `ip helper-address 192.168.0.18` en todas las subinterfaces del router.*

## Verificación

```cisco
Router# show ip dhcp pool
Router# show ip dhcp binding
```
