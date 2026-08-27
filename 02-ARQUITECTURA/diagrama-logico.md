# 🕸️ Diagrama Lógico de Red

El diseño lógico define cómo fluye la información a través de la infraestructura. La red base es `192.168.0.0/24` para IPv4 y `2001:db8::/48` para IPv6. Para mejorar la seguridad y el rendimiento, la red está segmentada utilizando **VLANs** (Virtual LAN).

```mermaid
graph TD
    Internet((Internet)) ===|WAN| FW[OPNsense Firewall<br/>192.168.0.1]
    
    FW ===|Trunk 802.1Q| Core[Switch Core L3]
    
    subgraph LAN [Red Local Central]
        Core --- V10[VLAN 10<br/>Dirección<br/>192.168.0.16/28]
        Core --- V20[VLAN 20<br/>Recepción<br/>192.168.0.32/28]
        Core --- V30[VLAN 30<br/>Marketing<br/>192.168.0.48/28]
        Core --- V40[VLAN 40<br/>Contabilidad<br/>192.168.0.64/28]
        Core --- V50[VLAN 50<br/>IT<br/>192.168.0.80/28]
        Core --- V60[VLAN 60<br/>RRHH<br/>192.168.0.96/28]
        Core --- V70[VLAN 70<br/>Servidores<br/>192.168.0.112/28]
        Core --- V80[VLAN 80<br/>Invitados (Wi-Fi)<br/>192.168.0.128/28]
    end
    
    %% Equipos Conectados
    V10 -.-> PCDIR[PC-DIR-01]
    V20 -.-> PCREC[PC-REC-01]
    V30 -.-> PCMKT[PCs Marketing x3]
    V40 -.-> PCCON[PCs Contabilidad x2]
    V50 -.-> PCIT[PCs IT x2]
    V60 -.-> PCRRHH[PC-RRHH-01]
    V80 -.-> Guests[Dispositivos Móviles]
    
    %% Servidores
    V70 === DC01[(DC01 - Windows Server<br/>AD/DNS<br/>192.168.0.114)]
    V70 === SRV01[(SRV01 - Ubuntu Server<br/>Docker/MySQL<br/>192.168.0.115)]
    
    classDef vlan fill:#f9f9f9,stroke:#333,stroke-width:2px;
    classDef server fill:#d4e6f1,stroke:#2980b9,stroke-width:2px;
    classDef fw fill:#fdedec,stroke:#c0392b,stroke-width:2px;
    
    class V10,V20,V30,V40,V50,V60,V70,V80 vlan;
    class DC01,SRV01 server;
    class FW fw;
```

### Configuración IP Base

- **Red Principal (IPv4)**: `192.168.0.0/24` (Subnetting mediante VLSM en bloques /28 para permitir hasta 14 hosts útiles por departamento).
- **Prefijo IPv6**: `2001:db8::/48`
- **Dominio**: `nexa.local`
- **Servidor DNS Principal**: `192.168.0.114` (DC01)
