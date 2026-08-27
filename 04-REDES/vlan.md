# Redes de Área Local Virtual (VLANs)

Las VLAN (Virtual LAN) nos permiten segmentar de forma lógica la red de NEXA Marketing & Consulting, aislando los dominios de broadcast, mejorando el rendimiento y aplicando políticas de seguridad entre departamentos, independientemente de la ubicación física de los usuarios.

## Tabla de VLANs

| ID VLAN | Nombre | Departamento / Propósito | Nivel de Seguridad |
|---------|--------|--------------------------|--------------------|
| 10 | Dirección | Gerencia | Alto |
| 20 | Recepción | Atención | Medio |
| 30 | Marketing | Operaciones MKT | Medio |
| 40 | Contabilidad| Finanzas | Alto |
| 50 | IT | Administración de Sistemas| Crítico |
| 60 | RRHH | Recursos Humanos | Alto |
| 70 | Servidores | DC01, SRV01 | Crítico |
| 80 | Invitados | Acceso a Internet WiFi/Capa2| Bajo |

## Asignación de Puertos en los Switches

Nuestra topología cuenta con un Switch Core/Distribución y dos Switches de Acceso.

### Switch Core
- **Fa0/1 - Fa0/2:** Enlaces Troncales (Trunk) hacia los Switches de Acceso.
- **Fa0/23 - Fa0/24:** VLAN 70 (Conexión hacia DC01 y SRV01).

### Switch Acceso 1
- **Fa0/1:** VLAN 10 (Dirección)
- **Fa0/2:** VLAN 20 (Recepción)
- **Fa0/3 - Fa0/5:** VLAN 30 (Marketing)
- **Fa0/6 - Fa0/7:** VLAN 40 (Contabilidad)

### Switch Acceso 2
- **Fa0/1 - Fa0/2:** VLAN 50 (IT)
- **Fa0/3:** VLAN 60 (RRHH)
- **Fa0/20 - Fa0/24:** VLAN 80 (Invitados)

## Configuración en Cisco IOS

### 1. Creación de VLANs (en todos los Switches)
```cisco
enable
configure terminal
vlan 10
 name Direccion
vlan 20
 name Recepcion
vlan 30
 name Marketing
vlan 40
 name Contabilidad
vlan 50
 name IT
vlan 60
 name RRHH
vlan 70
 name Servidores
vlan 80
 name Invitados
exit
```

### 2. Asignación de puertos de Acceso (Ejemplo Switch Acceso 1)
```cisco
interface fastEthernet 0/1
 switchport mode access
 switchport access vlan 10
 spanning-tree portfast

interface fastEthernet 0/2
 switchport mode access
 switchport access vlan 20
 spanning-tree portfast

interface range fastEthernet 0/3 - 5
 switchport mode access
 switchport access vlan 30
 spanning-tree portfast

interface range fastEthernet 0/6 - 7
 switchport mode access
 switchport access vlan 40
 spanning-tree portfast
```

## Verificación

Para verificar que las VLANs están creadas y los puertos correctamente asignados, utilizaremos el comando:

```cisco
Switch_Acceso_1# show vlan brief

VLAN Name                             Status    Ports
---- -------------------------------- --------- -------------------------------
1    default                          active    Fa0/8, Fa0/9, Fa0/10...
10   Direccion                        active    Fa0/1
20   Recepcion                        active    Fa0/2
30   Marketing                        active    Fa0/3, Fa0/4, Fa0/5
40   Contabilidad                     active    Fa0/6, Fa0/7
...
```
