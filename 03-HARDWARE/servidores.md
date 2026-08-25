# Hardware de Servidores

La infraestructura central de NEXA Marketing & Consulting se soporta sobre dos servidores físicos dedicados. Se han dimensionado para soportar el crecimiento de la empresa en los próximos años garantizando redundancia.

## 🗄️ DC01 — Controlador de Dominio

- **Sistema Operativo:** Windows Server 2022 Standard
- **Rol Principal:** Active Directory (AD DS), DNS, DHCP, GPO (Políticas de Grupo).
- **CPU:** Intel Xeon E-2336 (6 núcleos, 12 hilos, 2.9 GHz)
- **RAM:** 32 GB DDR4 ECC
- **Almacenamiento:** 2x 480 GB SSD SATA (RAID 1)
- **Red:** 2x 1 Gbps Ethernet (NIC Teaming)

### Diagrama de Almacenamiento DC01

```mermaid
graph TD
    subgraph Controlador de Hardware RAID
    R1[RAID 1 - Espejo]
    end
    
    R1 --> SSD1[SSD SATA 480GB<br/>OS & SYSVOL]
    R1 --> SSD2[SSD SATA 480GB<br/>Réplica exacta]
    
    style R1 fill:#f9f,stroke:#333,stroke-width:2px
```

**Justificación de RAID 1:** Un Controlador de Dominio almacena la base de datos de usuarios (NTDS.DIT). Si el disco falla y no hay redundancia, nadie en la empresa podría hacer login. RAID 1 crea un espejo exacto: si SSD1 muere, el sistema sigue funcionando ininterrumpidamente desde SSD2. 

---

## 🐧 SRV01 — Servidor de Aplicaciones y BBDD

- **Sistema Operativo:** Ubuntu Server 22.04 LTS
- **Servicios:** Motor Docker, MySQL (Sistema de tickets IT), Servidor SSH, Repositorio de Backups.
- **CPU:** Intel Xeon E-2336 (6 núcleos, 12 hilos)
- **RAM:** 32 GB DDR4 ECC
- **Almacenamiento Principal:** 2x 960 GB SSD SATA (RAID 1)
- **Almacenamiento Secundario:** 2x 2 TB HDD Enterprise (RAID 1)
- **Red:** 2x 1 Gbps Ethernet

### Diagrama de Almacenamiento SRV01

```mermaid
graph TD
    subgraph Controlador de Hardware RAID
    V1[Volumen 0: RAID 1 SSD]
    V2[Volumen 1: RAID 1 HDD]
    end
    
    V1 --> S1[SSD 960GB - Sistema y BBDD]
    V1 --> S2[SSD 960GB - Réplica]
    
    V2 --> H1[HDD 2TB - Backups y Archivos]
    V2 --> H2[HDD 2TB - Réplica]
    
    style V1 fill:#bbf,stroke:#333,stroke-width:2px
    style V2 fill:#bfb,stroke:#333,stroke-width:2px
```

**Justificación del Almacenamiento:** Se separa el sistema operativo y las bases de datos de rápida lectura/escritura (en los SSD rápidos en RAID 1) de la zona de almacenamiento en frío para las copias de seguridad (en discos mecánicos HDD más lentos pero de mayor capacidad en RAID 1).

---

## Conceptos Críticos de Hardware en Servidores

### 1. ¿Por qué Memoria ECC?
La memoria ECC (Error-Correcting Code) es estándar en servidores de grado empresarial (como los procesadores Xeon). A diferencia de la memoria RAM normal de los PCs, la RAM ECC tiene un chip adicional que **detecta y corrige errores de un solo bit** (bit flips) causados por radiación de fondo o interferencias eléctricas. 

En un servidor de Base de Datos (MySQL en SRV01) o de Directorio (DC01), un "bit flip" no corregido podría corromper la base de datos o causar un pantallazo azul, tirando abajo toda la infraestructura. ECC garantiza estabilidad 24/7.

### 2. NIC Teaming (Agrupación de Tarjetas de Red)
Ambos servidores cuentan con dos puertos Ethernet gigabit conectados al switch core. El NIC Teaming permite unirlos de forma lógica en una sola interfaz virtual. Esto ofrece:
- **Tolerancia a fallos:** Si un cable de red se rompe o un puerto del switch muere, el tráfico sigue fluyendo por la otra conexión.
- **Balanceo de carga:** Aumenta el ancho de banda disponible a 2 Gbps en situaciones de alta demanda.
