# Direccionamiento IPv6

La topología de red de NEXA Marketing & Consulting operará en un entorno **Dual Stack**, es decir, tanto IPv4 como IPv6 estarán activos y configurados simultáneamente en todos los dispositivos de la infraestructura.

## Estructura de la Dirección IPv6

El prefijo IPv6 asignado a nuestra organización es **`2001:db8:nexa::/48`** (nota: `nexa` representa los 16 bits hexadecimales de la porción del sitio, típicamente valores numéricos puros como `1a2b`, pero lo usaremos de forma figurativa para ilustrar el prefijo del sitio).

Las direcciones IPv6 tienen 128 bits:
- **Prefijo Global de Enrutamiento:** Los primeros 48 bits (`2001:db8:nexa`).
- **ID de Subred:** Los siguientes 16 bits (los usaremos para mapear los IDs de VLAN).
- **ID de Interfaz:** Los últimos 64 bits (host).

## Asignación por VLAN

Hemos decidido mapear el ID de la subred IPv6 directamente al número de la VLAN (en formato hexadecimal) para facilitar la administración.

| VLAN | Departamento | Subred IPv6 | Prefijo |
|------|--------------|-------------|---------|
| 10 | Dirección | `2001:db8:nexa:10::/64` | /64 |
| 20 | Recepción | `2001:db8:nexa:20::/64` | /64 |
| 30 | Marketing | `2001:db8:nexa:30::/64` | /64 |
| 40 | Contabilidad | `2001:db8:nexa:40::/64` | /64 |
| 50 | IT | `2001:db8:nexa:50::/64` | /64 |
| 60 | RRHH | `2001:db8:nexa:60::/64` | /64 |
| 70 | Servidores | `2001:db8:nexa:70::/64` | /64 |
| 80 | Invitados | `2001:db8:nexa:80::/64` | /64 |

## ¿Por qué un prefijo /64 para todas las subredes?

En IPv6, se recomienda de manera estándar que todas las subredes LAN utilicen un prefijo `/64`, independientemente de cuántos hosts vayan a existir. 
- Permite el uso de SLAAC (Stateless Address Autoconfiguration).
- Facilita la generación de IDs de interfaz (EUI-64).
- Hay suficientes direcciones en un /64 ($1.8 \times 10^{19}$) para no preocuparse nunca por la escasez en una red local.

## Direcciones Link-Local

Además de las direcciones Global Unicast indicadas arriba, los dispositivos utilizarán direcciones **Link-Local** (rango `fe80::/10`). 
Configuraremos el Router (Default Gateway) con una dirección Link-Local estática en cada subinterfaz, por ejemplo: `fe80::1`, para simplificar la configuración de los clientes.

## Autoconfiguración: SLAAC vs DHCPv6

Para los hosts clientes (Windows y Linux de usuarios), utilizaremos **SLAAC** junto con DHCPv6 Stateless (bandera 'O' en los Router Advertisements) para entregar la información del servidor DNS (IPv6 de DC01). 
Los servidores en la VLAN 70 tendrán sus direcciones IPv6 configuradas estáticamente.
