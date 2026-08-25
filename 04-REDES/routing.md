# Enrutamiento Inter-VLAN (Router-on-a-Stick)

Para permitir que los dispositivos de diferentes VLANs puedan comunicarse entre sí (de acuerdo con las políticas de seguridad), necesitamos un dispositivo de Capa 3. Hemos implementado la técnica de **Router-on-a-Stick** utilizando nuestro router principal de Cisco (ej. modelo 2911).

## Método Router-on-a-Stick

Este método utiliza un solo enlace físico conectado a un puerto configurado como Troncal (Trunk) en el Switch Core. En el router, la interfaz física (por ejemplo, GigabitEthernet0/0) se divide en múltiples **subinterfaces lógicas**, una para cada VLAN.

## Configuración en el Router

Para cada subinterfaz, activaremos la encapsulación 802.1Q con el ID de la VLAN correspondiente y asignaremos la primera dirección IP disponible de su subred calculada (nuestro Default Gateway).

```cisco
enable
configure terminal

! Encender la interfaz física principal
interface GigabitEthernet0/0
 no shutdown
 exit

! Subinterfaz VLAN 10 (Direccion) - 192.168.0.64/30
interface GigabitEthernet0/0.10
 encapsulation dot1Q 10
 ip address 192.168.0.65 255.255.255.252
 exit

! Subinterfaz VLAN 20 (Recepcion) - 192.168.0.68/30
interface GigabitEthernet0/0.20
 encapsulation dot1Q 20
 ip address 192.168.0.69 255.255.255.252
 exit

! Subinterfaz VLAN 30 (Marketing) - 192.168.0.32/28
interface GigabitEthernet0/0.30
 encapsulation dot1Q 30
 ip address 192.168.0.33 255.255.255.240
 exit

! Subinterfaz VLAN 40 (Contabilidad) - 192.168.0.48/29
interface GigabitEthernet0/0.40
 encapsulation dot1Q 40
 ip address 192.168.0.49 255.255.255.248
 exit

! Subinterfaz VLAN 50 (IT) - 192.168.0.56/29
interface GigabitEthernet0/0.50
 encapsulation dot1Q 50
 ip address 192.168.0.57 255.255.255.248
 exit

! Subinterfaz VLAN 60 (RRHH) - 192.168.0.72/30
interface GigabitEthernet0/0.60
 encapsulation dot1Q 60
 ip address 192.168.0.73 255.255.255.252
 exit

! Subinterfaz VLAN 70 (Servidores) - 192.168.0.16/28
interface GigabitEthernet0/0.70
 encapsulation dot1Q 70
 ip address 192.168.0.17 255.255.255.240
 exit

! Subinterfaz VLAN 80 (Invitados) - 192.168.0.0/28
interface GigabitEthernet0/0.80
 encapsulation dot1Q 80
 ip address 192.168.0.1 255.255.255.240
 exit
```

## Enrutamiento Estático hacia Internet

Para que el tráfico de la empresa llegue a Internet, el router necesita una ruta estática por defecto que apunte al equipo del ISP conectado en la interfaz WAN (ej. GigabitEthernet0/1).

```cisco
! Ruta por defecto (todas las redes desconocidas hacia la interfaz de salida o IP del ISP)
ip route 0.0.0.0 0.0.0.0 GigabitEthernet0/1
```

## Comandos de Verificación

Verifica la tabla de rutas del router y prueba la conectividad (ping) desde las subinterfaces.

```cisco
Router# show ip route
Router# show ip interface brief
Router# ping 192.168.0.18  ! Ping al DC01
```
