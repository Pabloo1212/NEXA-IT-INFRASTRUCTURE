# Infraestructura de Red

La topología de red de NEXA Marketing & Consulting se basa en un diseño jerárquico simplificado para PyMEs, asegurando segmentación mediante VLANs, seguridad perimetral y fiabilidad eléctrica.

## Listado de Equipamiento Perimetral y de Conmutación

| Dispositivo | Modelo | Función Principal |
|-------------|--------|-------------------|
| **Router** | Cisco ISR 4321 | Enrutamiento WAN, conexión a la fibra óptica del ISP, NAT/PAT. |
| **Firewall** | OPNsense Appliance (Protectli Vault FW4B) | Filtrado de paquetes, IPS/IDS, terminación de túneles VPN. |
| **Switch Core** | Cisco Catalyst 2960-X (24-port PoE+) | Gestionable (Layer 2+), enrutamiento inter-VLAN básico, da energía por red (PoE) al punto de acceso Wi-Fi. |
| **Switch Acceso** | Cisco Catalyst 2960 (24-port) | Conectividad de las estaciones de trabajo de los distintos departamentos. |
| **Punto de Acceso**| Ubiquiti UniFi AP AC Pro | Cobertura Wi-Fi para invitados (VLAN aislada) y dispositivos móviles de empleados. |

## Infraestructura Pasiva y Energía

| Elemento | Descripción |
|----------|-------------|
| **Rack** | Rack Mural / de Pared de 12U (Unidades de Rack). |
| **Patch Panel** | Panel de parcheo de 24 puertos Categoría 6, centraliza el cableado del edificio. |
| **SAI / UPS** | APC Back-UPS Pro 1500VA. Proporciona respaldo de batería ante cortes eléctricos. |
| **Cableado** | Cable Cat6 UTP para el tendido horizontal (oficinas) y Cat6 STP para el "backbone" o saltos cortos en el rack. |

---

## Diagrama de Disposición del Rack (Elevación 12U)

El Rack de 12U (1U = 4.44 cm de alto) está organizado desde arriba (elementos pasivos) hacia abajo (elementos pesados/energía).

```mermaid
block-beta
  columns 1
  
  R1["12U: Panel de Parcheo 24p Cat6"]
  R2["11U: Organizador de cables (Pasahilos)"]
  R3["10U: Switch Core Cisco Catalyst 2960-X PoE+"]
  R4["9U: Switch Acceso Cisco Catalyst 2960"]
  R5["8U: Organizador de cables (Pasahilos)"]
  R6["7U: Router Cisco ISR 4321"]
  R7["6U: Firewall OPNsense (Protectli Vault) + Bandeja"]
  R8["5U: Libre (Expansión futura)"]
  R9["4U: Servidor SRV01 (Caja formato rack 1U)"]
  R10["3U: Servidor DC01 (Caja formato rack 1U)"]
  R11["2U: Libre (Ventilación)"]
  R12["1U: SAI / UPS APC 1500VA (Base del Rack)"]
  
  style R1 fill:#ddd
  style R3 fill:#bbf
  style R4 fill:#bbf
  style R6 fill:#fbb
  style R7 fill:#fbb
  style R9 fill:#dfd
  style R10 fill:#dfd
  style R12 fill:#f96
```

### Consideraciones del Diseño del Rack:
- **Calor y flujo de aire:** Los equipos que más se calientan (servidores) tienen espacio de ventilación por encima.
- **Peso:** El UPS (las baterías son muy pesadas) siempre debe colocarse en la posición más baja del rack (1U) por razones de centro de gravedad.
- **Cableado limpio:** Se alternan patch panels y switches con organizadores de cables para evitar "espaguetis" de cables UTP.
