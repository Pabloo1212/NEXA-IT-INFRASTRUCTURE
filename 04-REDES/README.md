# Documentación de Redes - NEXA Marketing & Consulting

Bienvenido a la sección de documentación de infraestructura de red para **NEXA Marketing & Consulting**.

En este directorio se detalla el diseño, la configuración y el despliegue de toda la topología de red de la empresa, que cuenta con 10 empleados distribuidos en 6 departamentos.

## Contenidos

Esta documentación se divide en las siguientes áreas clave:

- **[Direccionamiento IPv4](direccionamiento-ipv4.md):** Cálculo y asignación de subredes utilizando VLSM desde la red base `192.168.0.0/24`.
- **[Subnetting y VLSM](subnetting-vlsm.md):** Conceptos teóricos y ejercicios prácticos de subnetting.
- **[Direccionamiento IPv6](direccionamiento-ipv6.md):** Asignación y estructura del prefijo IPv6 `2001:db8:nexa::/48`.
- **[VLANs](vlan.md):** Documentación completa sobre la segmentación en Capa 2 (VLANs) y asignación de puertos.
- **[Trunking](trunk.md):** Configuración de enlaces troncales mediante 802.1Q.
- **[Enrutamiento Inter-VLAN](routing.md):** Configuración de Router-on-a-Stick y enrutamiento estático.
- **[DHCP](dhcp.md):** Asignación dinámica de direcciones IP.
- **[DNS](dns.md):** Resolución de nombres interna y externa.
- **[NAT](nat.md):** Traducción de direcciones de red (PAT) para el acceso a Internet.
- **[Listas de Control de Acceso (ACL)](acl.md):** Políticas de filtrado de tráfico por departamento.
- **[Seguridad de Red](seguridad-red.md):** Políticas generales, seguridad en puertos y matriz de tráfico.
- **[Guía de Packet Tracer](packet-tracer/README.md):** Instrucciones paso a paso para simular esta topología en Cisco Packet Tracer.

Todos los diseños aquí descritos están orientados a asegurar un entorno escalable, eficiente y seguro.
