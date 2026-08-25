# 🏢 Diagrama Físico y Hardware

El despliegue físico de NEXA se centraliza en un único **Rack de 12U** situado en la sala técnica (CPD) anexa al departamento de IT.

## Disposición del Rack (12U)

El rack aloja todos los elementos pasivos (cableado) y activos (electrónica de red y servidores) que dan servicio a la oficina.

```mermaid
block-beta
  columns 1
  U12["12U - OPNsense Firewall (1U)"]
  U11["11U - Switch Core L3 24 puertos (1U)"]
  U10["10U - Switch Acceso L2 24 puertos PoE (1U)"]
  U09["09U - Organizador de Cables (1U)"]
  U08["08U - Patch Panel 24 Puertos Cat6 (1U)"]
  U07["07U - Patch Panel 24 Puertos Cat6 (1U)"]
  U06["06U - Vacío / Expansión (1U)"]
  U05["05U - Vacío / Expansión (1U)"]
  U04["04U - DC01 Windows Server (Servidor Rack 1U)"]
  U03["03U - SRV01 Ubuntu Server (Servidor Rack 1U)"]
  U02["02U - SAI / UPS 1500VA (2U)"]
  U01["01U - SAI / UPS 1500VA (2U)"]
```

## Cableado Estructurado

- Toda la oficina está cableada con **UTP Categoría 6**.
- Cada puesto de trabajo cuenta con una roseta doble (Datos + Voz sobre IP).
- El cableado discurre por falso techo o suelo técnico desde el rack principal hasta las distintas áreas departamentales.
- Los puntos de acceso Wi-Fi están conectados al Switch de Acceso que proporciona alimentación a través de **PoE** (Power over Ethernet).

## Layout Físico de la Oficina

1. **Recepción**: Ubicada en la entrada. Conexión a roseta configurada en VLAN 20.
2. **Dirección**: Despacho privado. VLAN 10.
3. **Open Space**: Área diáfana compartida por Marketing (VLAN 30) y Contabilidad (VLAN 40).
4. **Despacho RRHH**: Privacidad requerida por protección de datos. VLAN 60.
5. **Departamento IT y Sala de Servidores (CPD)**: Acceso restringido mediante cerradura electrónica. VLAN 50 y VLAN 70 (servidores).
