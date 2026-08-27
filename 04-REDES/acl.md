# Listas de Control de Acceso (ACL)

Las ACLs en Cisco IOS son filtros de paquetes que permiten controlar el flujo de tráfico dentro de la red corporativa. Hemos definido políticas estrictas de seguridad por departamento para **NEXA**.

## Tipos de ACL

- **Estándar (1-99):** Filtran únicamente basándose en la IP de origen. Deben colocarse lo más cerca posible del **destino**.
- **Extendidas (100-199):** Filtran basándose en la IP de origen, IP de destino, protocolo (TCP, UDP, ICMP) y número de puerto. Deben colocarse lo más cerca posible del **origen**.

Para nuestro escenario, utilizaremos **ACLs Extendidas**, ya que nos brindan la granularidad necesaria.

## Políticas de Seguridad y Reglas

### 1. Marketing (VLAN 30)
- **Permitido:** Internet, Servidores (VLAN 70).
- **Denegado:** Contabilidad (VLAN 40).
```cisco
access-list 130 deny ip 192.168.0.32 0.0.0.15 192.168.0.48 0.0.0.7  ! Denegar a Contabilidad
access-list 130 permit ip 192.168.0.32 0.0.0.15 any                 ! Permitir resto (Internet y Servidores)
! Aplicar en subinterfaz G0/0.30 IN
```

### 2. Contabilidad (VLAN 40)
- **Permitido:** Internet, Servidores.
- **Denegado:** Marketing.
```cisco
access-list 140 deny ip 192.168.0.48 0.0.0.7 192.168.0.32 0.0.0.15
access-list 140 permit ip 192.168.0.48 0.0.0.7 any
! Aplicar en subinterfaz G0/0.40 IN
```

### 3. IT (VLAN 50) y Dirección (VLAN 10)
- **Permitido:** Acceso administrativo a todo, sin restricciones.
*(No aplicamos ninguna ACL denegatoria en las interfaces IN de IT ni Dirección).*

### 4. RRHH (VLAN 60)
- **Permitido:** Internet y Servidores.
- *(Implícitamente, bloquearemos hacia otras VLANs que no sean Servidores 70 o Internet, usando una regla para Servidores y otra para el resto fuera de la 192.168.0.0).*
```cisco
access-list 160 permit ip 192.168.0.72 0.0.0.3 192.168.0.16 0.0.0.15  ! Hacia Servidores
access-list 160 deny ip 192.168.0.72 0.0.0.3 192.168.0.0 0.0.0.255    ! Denegar a la LAN
access-list 160 permit ip 192.168.0.72 0.0.0.3 any                    ! Hacia Internet
! Aplicar en subinterfaz G0/0.60 IN
```

### 5. Invitados (VLAN 80)
- **Permitido:** SOLAMENTE Internet. Ningún recurso interno.
```cisco
access-list 180 deny ip 192.168.0.0 0.0.0.15 192.168.0.0 0.0.0.255    ! Denegar toda la LAN
access-list 180 permit ip 192.168.0.0 0.0.0.15 any                    ! Permitir resto (Internet)
! Aplicar en subinterfaz G0/0.80 IN
```

## Aplicación de ACLs en las Interfaces (Cisco IOS)

Las listas deben ser aplicadas en la subinterfaz lógica correspondiente en la dirección **IN** (entrando al router desde la red del departamento).

```cisco
interface GigabitEthernet0/0.30
 ip access-group 130 in
 exit

interface GigabitEthernet0/0.40
 ip access-group 140 in
 exit

interface GigabitEthernet0/0.60
 ip access-group 160 in
 exit

interface GigabitEthernet0/0.80
 ip access-group 180 in
 exit
```

## Verificación

```cisco
Router# show access-lists
Router# show ip interface
```
*(Los contadores de hits mostrarán si los paquetes están siendo bloqueados/permitidos).*
