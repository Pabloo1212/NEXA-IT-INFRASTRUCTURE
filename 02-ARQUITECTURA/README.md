# 🏛️ Arquitectura de la Infraestructura IT

Esta sección detalla el diseño global de la infraestructura tecnológica de **NEXA Marketing & Consulting**, abarcando tanto la capa lógica (redes, segmentación, servicios) como la capa física (cableado, disposición del rack, CPD).

La arquitectura ha sido diseñada siguiendo los principios de **escalabilidad, seguridad y alta disponibilidad**, preparando a la empresa para su crecimiento futuro.

## Capas de la Infraestructura

1. **Capa Perimetral (Seguridad y Enrutamiento)**: Un firewall OPNsense gestiona todo el tráfico de entrada/salida (WAN a LAN), configurado con NAT y reglas estrictas de filtrado. Actúa también como servidor DHCP y enrutador inter-VLAN si se requiere.
2. **Capa de Distribución/Core**: Un switch capa 3 centraliza el tráfico local de alta velocidad.
3. **Capa de Acceso**: Switches de capa 2 proporcionan conectividad directa a los equipos finales (PCs, impresoras) y puntos de acceso Wi-Fi.
4. **Capa de Servicios (Servidores)**: Dos servidores ubicados en una VLAN dedicada y aislada, proporcionando servicios críticos:
   - **DC01 (Windows Server)**: Gestión de identidades (Active Directory), resolución de nombres (DNS) y políticas de seguridad (GPOs).
   - **SRV01 (Ubuntu Server)**: Plataforma de contenedores (Docker) y base de datos relacional (MySQL).

Explora los diagramas en esta carpeta para conocer el diseño en profundidad:
- [Diagrama Lógico](diagrama-logico.md)
- [Diagrama Físico](diagrama-fisico.md)
