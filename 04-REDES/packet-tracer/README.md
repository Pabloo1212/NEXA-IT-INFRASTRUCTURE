# Guía de Implementación en Cisco Packet Tracer

Esta guía está dirigida a los estudiantes de ASIR y personal técnico que necesite construir, simular o probar el entorno de red de **NEXA Marketing & Consulting** utilizando Cisco Packet Tracer.

## Topología Física / Rack View

En la vista física (*Physical Workspace*), organizaremos los equipos en un único **Rack de Telecomunicaciones** principal (MDF):

1. **Router de Borde / Core:** Cisco 2911 (o 4331).
2. **Switch de Distribución (Core):** Cisco 2960-24TT (Switch Core).
3. **Switches de Acceso:** 2x Cisco 2960-24TT apilados en el rack.
4. **Servidores (VLAN 70):** 
   - 1 Server-PT renombrado a `DC01` (Windows Server / DNS).
   - 1 Server-PT renombrado a `SRV01` (Ubuntu / Tickets).

## Conexiones y Cableado

Usa cable de **cobre directo (Copper Straight-Through)** para conectar:
- Switch Core a los Switches de Acceso.
- Router (G0/0) al Switch Core (Fa0/1).
- PCs a los Switches de Acceso en sus puertos correspondientes (ver `vlan.md`).

## Checklist de Configuración Paso a Paso

Sigue este orden para construir la simulación y evitar problemas:

- [ ] **Paso 1: Diseño Físico:** Añadir todos los dispositivos al área de trabajo y conectar los cables según los puertos definidos.
- [ ] **Paso 2: VLANs (Capa 2):** Configurar las VLAN 10, 20, 30, 40, 50, 60, 70 y 80 en los 3 switches.
- [ ] **Paso 3: Puertos de Acceso:** Asignar los puertos conectados a los PCs a su respectiva VLAN en modo acceso.
- [ ] **Paso 4: Trunks:** Configurar enlaces troncales (`mode trunk`) entre switches y entre Switch Core y Router.
- [ ] **Paso 5: Router-on-a-Stick:** Encender G0/0 en el Router y configurar las subinterfaces con la IP de Gateway `.1Q` correspondiente según `direccionamiento-ipv4.md`.
- [ ] **Paso 6: DHCP:** Configurar los Pools de DHCP en el Router y excluir IPs estáticas.
- [ ] **Paso 7: Prueba de PC:** Abrir un PC cliente, seleccionar DHCP en su IP Configuration y verificar que obtiene una IP de su respectiva subred.
- [ ] **Paso 8: IP Estática de Servidores:** Configurar DC01 (`192.168.0.18`) y SRV01 (`192.168.0.19`) manualmente.
- [ ] **Paso 9: DNS:** En el simulador de DC01 (Services > DNS), añadir el registro `A` de `srv01.nexa.local` apuntando a `192.168.0.19`. Encender el servicio DNS.
- [ ] **Paso 10: ACLs:** Crear y aplicar las Listas de Acceso en las subinterfaces del Router para aislar departamentos según `acl.md`.

## Pruebas Finales (Testing)

Desde el icono de mensajería (PDU) o por consola, realiza las siguientes pruebas:

1. PC Dirección debe hacer ping a cualquier lugar (Exitosa).
2. PC Marketing debe hacer ping a SRV01 (Exitosa).
3. PC Marketing debe hacer ping a PC Contabilidad (Fallida - Bloqueada por ACL).
4. PC IT haciendo `nslookup srv01.nexa.local` debe resolver `.19` exitosamente.

¡Felicidades! La infraestructura de la sede de NEXA funciona correctamente.
