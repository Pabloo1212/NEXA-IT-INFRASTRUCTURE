# 🏢 NEXA IT Infrastructure — Proyecto de Infraestructura IT para PYME

Bienvenido al repositorio del proyecto **NEXA IT Infrastructure**. Este es un proyecto de portfolio que abarca los conocimientos adquiridos en las cuatro asignaturas de primer año del ciclo de Formación Profesional de Grado Superior en **Administración de Sistemas Informáticos en Red (ASIR)** en España.

El proyecto simula el diseño, implementación y documentación completa de la infraestructura tecnológica para una empresa ficticia llamada **NEXA Marketing & Consulting**, asegurando una base sólida, segura y escalable para sus operaciones diarias.

---

## 📚 Relación con Asignaturas ASIR

Este proyecto integra conceptos de los siguientes módulos:

| Módulo ASIR | Sección del Proyecto | Descripción |
| :--- | :--- | :--- |
| **Fundamentos de Hardware (FHW)** | Arquitectura Física | Diseño del CPD, rack, cableado, elección de servidores y equipos, SAI. |
| **Implantación de Sistemas Operativos (ISO)** | Sistemas Operativos y Servicios | Windows Server (AD, DNS, GPO), Ubuntu Server, virtualización. |
| **Planificación y Administración de Redes (PAR)** | Arquitectura de Red | Diseño VLSM, VLANs, enrutamiento, IPv6, configuración de OPNsense/Switch. |
| **Gestión de Bases de Datos (GBD)** | Base de Datos | Implementación de MySQL para sistema de tickets IT, diseño relacional. |

---

## 🏗️ Resumen de Arquitectura

La infraestructura de red sigue una topología en estrella jerárquica con segmentación lógica mediante VLANs.

```mermaid
graph TD
    Internet((Internet)) --- FW[Firewall OPNsense]
    FW --- Core[Switch Core L3]
    
    subgraph VLANs y Segmentación
        Core --- V10[VLAN 10 - Dirección]
        Core --- V20[VLAN 20 - Recepción]
        Core --- V30[VLAN 30 - Marketing]
        Core --- V40[VLAN 40 - Contabilidad]
        Core --- V50[VLAN 50 - IT]
        Core --- V60[VLAN 60 - RRHH]
        Core --- V70[VLAN 70 - Servidores]
        Core --- V80[VLAN 80 - Invitados]
    end
    
    V70 --- DC01[(DC01<br/>Windows Server<br/>AD/DNS/GPO)]
    V70 --- SRV01[(SRV01<br/>Ubuntu Server<br/>Docker/MySQL/SSH)]
```

---

## 📑 Tabla de Contenidos

1. [La Empresa (NEXA)](#)
2. [Arquitectura e Infraestructura](#)
3. [Diseño de Red (VLSM, VLANs, IPv6)](#)
4. [Hardware y Rack](#)
5. [Firewall y Seguridad (OPNsense)](#)
6. [Windows Server (Active Directory, DNS, GPOs)](#)
7. [Linux Server (Ubuntu, Docker)](#)
8. [Base de Datos (MySQL)](#)
9. [Copias de Seguridad y Alta Disponibilidad](#)
10. [Monitorización](#)
11. [Políticas de Seguridad y Cumplimiento](#)
12. [Presupuesto y Conclusiones](#)

*(Nota: Enlazar a las secciones a medida que se desarrolla el proyecto).*

---

## 🛠️ Tecnologías Utilizadas

- **Sistemas Operativos**: Windows Server 2022, Ubuntu Server 22.04 LTS, Windows 11 (Clientes).
- **Servicios de Red y Directorio**: Active Directory, DNS, DHCP, GPOs.
- **Redes y Seguridad**: Cisco Packet Tracer (simulación), OPNsense (Firewall/Router), VLANs, IPv4/IPv6, VLSM.
- **Virtualización y Contenedores**: Docker, Docker Compose, VirtualBox / VMware.
- **Bases de Datos**: MySQL.
- **Scripting**: Bash, PowerShell.

---

## 🏢 Sobre NEXA Marketing & Consulting

**NEXA Marketing & Consulting** es una empresa ficticia, fundada en Madrid, especializada en marketing digital, diseño gráfico y consultoría. Cuenta con una plantilla de 10 empleados distribuidos en 6 departamentos. Su crecimiento reciente exige una infraestructura IT profesionalizada y centralizada bajo el dominio `nexa.local`.

---

## 👨‍💻 Autor

- **Nombre del Alumno**: [Tu Nombre/Estudiante ASIR]
- **Ciclo**: 1º ASIR

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo LICENSE para más detalles.
