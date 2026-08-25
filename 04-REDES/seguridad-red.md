# Políticas de Seguridad de Red

En NEXA Marketing & Consulting, la seguridad es prioritaria. Este documento consolida nuestras políticas de red (Capa 2 y Capa 3).

## Matriz de Tráfico (Quién habla con Quién)

| Origen \ Destino | Servidores (70) | Marketing (30) | Contab (40) | IT (50) | RRHH (60) | Internet |
|------------------|-----------------|----------------|-------------|---------|-----------|----------|
| **Dirección (10)**| Permitido | Permitido | Permitido | Permitido| Permitido | Permitido|
| **Marketing (30)**| Permitido | - | **Denegado**| Permitido| Permitido | Permitido|
| **Contab (40)** | Permitido | **Denegado** | - | Permitido| Permitido | Permitido|
| **IT (50)** | Permitido | Permitido | Permitido | - | Permitido | Permitido|
| **RRHH (60)** | Permitido | **Denegado** | **Denegado**| **Denegado**| - | Permitido|
| **Invitados (80)**| **Denegado** | **Denegado** | **Denegado**| **Denegado**| **Denegado**| Permitido|

*La implementación técnica de esta matriz se realiza mediante las Listas de Control de Acceso (ACLs) detalladas en `acl.md`.*

## Seguridad en Capa 2 (Switching)

### 1. Port Security (Seguridad de Puerto)
Para prevenir ataques de suplantación MAC, conexión de switches no autorizados (Rogue Switches) o envenenamiento CAM, todos los puertos de acceso están configurados con `port-security`.

```cisco
interface range fastEthernet 0/1 - 24
 switchport mode access
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address sticky
 switchport port-security violation restrict
```
*Si un usuario desconecta el PC oficial y conecta un PC personal, el puerto descartará el tráfico (restrict) y enviará una alerta SNMP.*

### 2. Prevención de Bucles (Spanning-Tree / BPDU Guard)
Todos los puertos orientados a usuarios tienen activo `portfast` para arrancar rápido y `bpduguard` para bloquear inmediatamente el puerto si se recibe un paquete BPDU (evitando bucles de nivel 2 causados por switches introducidos por empleados).

```cisco
interface range fastEthernet 0/1 - 24
 spanning-tree portfast
 spanning-tree bpduguard enable
```

### 3. Mitigación de Rogue DHCP
No se permite que los usuarios conecten routers que puedan repartir DHCP no válidos. Esto se mitigará usando **DHCP Snooping** en un entorno avanzado:

```cisco
ip dhcp snooping
ip dhcp snooping vlan 10,20,30,40,50,60,70,80
! Interfaz hacia el router legítimo:
interface fastEthernet 0/24
 ip dhcp snooping trust
```

## Buenas Prácticas Implementadas

- **Shutdown en Puertos No Usados:** Cualquier puerto que no esté asignado a un PC, debe configurarse con `shutdown`.
- **Contraseñas Seguras:** `enable secret` con cifrado en switches y router.
- **Acceso Remoto Seguro:** Se utilizará SSHv2 en lugar de Telnet para administrar la red de manera remota.
