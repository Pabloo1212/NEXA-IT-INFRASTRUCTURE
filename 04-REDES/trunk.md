# Configuración de Enlaces Troncales (Trunks)

Para que el tráfico de las múltiples VLANs pueda circular entre los distintos switches de la red (Switch Core y Switches de Acceso), así como hacia el Router para su enrutamiento, es obligatorio configurar **Enlaces Troncales**.

## ¿Qué es un Trunk Link?

Un enlace troncal o *trunk* es un enlace punto a punto entre uno o más switches o entre un switch y un router. Un trunk transporta el tráfico de múltiples VLANs a través de un único enlace físico.

## IEEE 802.1Q

El estándar IEEE 802.1Q es el protocolo de encapsulación utilizado en redes modernas para etiquetar tramas Ethernet (tagging) e identificar a qué VLAN pertenece cada paquete. Inserta una cabecera de 4 bytes en la trama original Ethernet.

## VLAN Nativa

La VLAN nativa se encarga de transportar todo el tráfico sin etiquetar (untagged) a través del enlace troncal. Por defecto, en Cisco, la VLAN nativa es la VLAN 1. Por motivos de seguridad, es una buena práctica cambiar la VLAN nativa a una VLAN no utilizada (por ejemplo, VLAN 99). En esta topología, mantendremos la simplificación usando la configuración predeterminada, pero se debe tener en cuenta como política de endurecimiento en el futuro.

## Configuración en Cisco IOS

### Switch Core (Enlaces a Switch Acceso 1 y 2)
```cisco
enable
configure terminal
interface range fastEthernet 0/1 - 2
 switchport trunk encapsulation dot1q  ! Requerido en switches L3 antiguos
 switchport mode trunk
 switchport nonegotiate                ! Desactiva DTP para mayor seguridad
 exit
```

*(Nota: En switches modernos como la serie 2960 de Packet Tracer, 802.1Q es la única encapsulación y el primer comando de encapsulation no es necesario).*

### Switch Acceso 1 y 2 (Enlaces al Switch Core)
```cisco
enable
configure terminal
interface fastEthernet 0/24  ! Suponiendo que Fa0/24 es el uplink al Core
 switchport mode trunk
 switchport nonegotiate
 exit
```

## Verificación de Trunking

Para comprobar qué puertos están operando como trunks y qué VLANs están permitidas:

```cisco
SwitchCore# show interfaces trunk

Port        Mode             Encapsulation  Status        Native vlan
Fa0/1       on               802.1q         trunking      1
Fa0/2       on               802.1q         trunking      1

Port        Vlans allowed on trunk
Fa0/1       1-4094
Fa0/2       1-4094

Port        Vlans allowed and active in management domain
Fa0/1       1,10,20,30,40,50,60,70,80
Fa0/2       1,10,20,30,40,50,60,70,80
```
