# Direccionamiento IPv4 y VLSM

El direccionamiento de red IPv4 para **NEXA Marketing & Consulting** se basa en la dirección de red privada `192.168.0.0/24`. Para optimizar el uso del espacio de direcciones y aplicar las mejores prácticas de segmentación, hemos implementado **VLSM** (Variable Length Subnet Mask).

## Requisitos de Host por VLAN

La empresa cuenta con los siguientes requisitos:

- **VLAN 80 (Invitados):** 10 hosts
- **VLAN 70 (Servidores):** 5 hosts
- **VLAN 30 (Marketing):** 5 hosts
- **VLAN 40 (Contabilidad):** 4 hosts
- **VLAN 50 (IT):** 4 hosts
- **VLAN 10 (Dirección):** 2 hosts
- **VLAN 20 (Recepción):** 2 hosts
- **VLAN 60 (RRHH):** 2 hosts

## Cálculo VLSM Paso a Paso

Para calcular VLSM, ordenamos las subredes de mayor a menor necesidad de hosts.

1. **VLAN 80 (Invitados):** Necesita 10 hosts. 
   - Fórmula: $2^n - 2 \ge 10 \rightarrow n=4$ (14 hosts útiles).
   - Máscara: /28 (255.255.255.240)
   - Red: `192.168.0.0/28`

2. **VLAN 70 (Servidores):** Necesita 5 hosts.
   - Fórmula: $2^n - 2 \ge 5 \rightarrow n=4$ (14 hosts útiles).
   - Máscara: /28
   - Red: `192.168.0.16/28`

3. **VLAN 30 (Marketing):** Necesita 5 hosts.
   - Fórmula: $2^n - 2 \ge 5 \rightarrow n=4$ (14 hosts útiles).
   - Máscara: /28
   - Red: `192.168.0.32/28`

4. **VLAN 40 (Contabilidad):** Necesita 4 hosts.
   - Fórmula: $2^n - 2 \ge 4 \rightarrow n=3$ (6 hosts útiles).
   - Máscara: /29 (255.255.255.248)
   - Red: `192.168.0.48/29`

5. **VLAN 50 (IT):** Necesita 4 hosts.
   - Fórmula: $2^n - 2 \ge 4 \rightarrow n=3$ (6 hosts útiles).
   - Máscara: /29
   - Red: `192.168.0.56/29`

6. **VLAN 10 (Dirección):** Necesita 2 hosts.
   - Fórmula: $2^n - 2 \ge 2 \rightarrow n=2$ (2 hosts útiles).
   - Máscara: /30 (255.255.255.252)
   - Red: `192.168.0.64/30`

7. **VLAN 20 (Recepción):** Necesita 2 hosts.
   - Fórmula: $2^n - 2 \ge 2 \rightarrow n=2$ (2 hosts útiles).
   - Máscara: /30
   - Red: `192.168.0.68/30`

8. **VLAN 60 (RRHH):** Necesita 2 hosts.
   - Fórmula: $2^n - 2 \ge 2 \rightarrow n=2$ (2 hosts útiles).
   - Máscara: /30
   - Red: `192.168.0.72/30`

9. **Enlaces Punto a Punto:** (Routers, si fuera necesario)
   - Red: `192.168.0.76/30`, etc.

## Tabla de Direccionamiento IP Completa

| VLAN | Nombre | Dirección de Red | CIDR | Máscara de Subred | Primer IP (Gateway) | Último IP | Broadcast | Rango DHCP |
|------|--------|------------------|------|-------------------|---------------------|-----------|-----------|------------|
| 80 | Invitados | 192.168.0.0 | /28 | 255.255.255.240 | 192.168.0.1 | 192.168.0.14 | 192.168.0.15 | .2 - .14 |
| 70 | Servidores | 192.168.0.16 | /28 | 255.255.255.240 | 192.168.0.17 | 192.168.0.30 | 192.168.0.31 | IP Estática|
| 30 | Marketing | 192.168.0.32 | /28 | 255.255.255.240 | 192.168.0.33 | 192.168.0.46 | 192.168.0.47 | .34 - .46 |
| 40 | Contabilidad| 192.168.0.48 | /29 | 255.255.255.248 | 192.168.0.49 | 192.168.0.54 | 192.168.0.55 | .50 - .54 |
| 50 | IT | 192.168.0.56 | /29 | 255.255.255.248 | 192.168.0.57 | 192.168.0.62 | 192.168.0.63 | .58 - .62 |
| 10 | Dirección | 192.168.0.64 | /30 | 255.255.255.252 | 192.168.0.65 | 192.168.0.66 | 192.168.0.67 | .66 - .66 |
| 20 | Recepción | 192.168.0.68 | /30 | 255.255.255.252 | 192.168.0.69 | 192.168.0.70 | 192.168.0.71 | .70 - .70 |
| 60 | RRHH | 192.168.0.72 | /30 | 255.255.255.252 | 192.168.0.73 | 192.168.0.74 | 192.168.0.75 | .74 - .74 |

## Asignación Específica a Dispositivos

- **Servidores (IPs Estáticas en VLAN 70):**
  - **DC01** (Windows Server): `192.168.0.18`
  - **SRV01** (Ubuntu Server): `192.168.0.19`

- **Empleados (Vía DHCP, pero predecible):**
  - PC-Dir01: `192.168.0.66` (VLAN 10)
  - PC-Rec01: `192.168.0.70` (VLAN 20)
  - PC-Mkt01, PC-Mkt02, PC-Mkt03: `192.168.0.34`, `.35`, `.36` (VLAN 30)
  - PC-Cont01, PC-Cont02: `192.168.0.50`, `.51` (VLAN 40)
  - PC-IT01, PC-IT02: `192.168.0.58`, `.59` (VLAN 50)
  - PC-RRHH01: `192.168.0.74` (VLAN 60)
