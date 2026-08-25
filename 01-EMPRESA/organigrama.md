# 📊 Organigrama

El siguiente diagrama muestra la estructura jerárquica de **NEXA Marketing & Consulting**.

```mermaid
graph TD
    DIR["Carlos Mendoza<br/>(Director General)"]
    
    REC["Ana Ruiz<br/>(Recepción)"]
    RRHH["Carmen Iglesias<br/>(Resp. RRHH)"]
    
    MKT_D["Marketing"]
    CON_D["Contabilidad"]
    IT_D["IT (Sistemas)"]
    
    DIR --> REC
    DIR --> RRHH
    DIR --> MKT_D
    DIR --> CON_D
    DIR --> IT_D
    
    MKT_D --> MKT1["Laura Sánchez<br/>(Diseño Gráfico)"]
    MKT_D --> MKT2["Pablo Torres<br/>(Community Manager)"]
    MKT_D --> MKT3["Sofía Navarro<br/>(Content Creator)"]
    
    CON_D --> CON1["Miguel Ángel Herrera<br/>(Contable Senior)"]
    CON_D --> CON2["Elena Moreno<br/>(Contable Junior)"]
    
    IT_D --> IT1["David López<br/>(Admin. Sistemas)"]
    IT_D --> IT2["Alejandro Ruiz<br/>(Técnico Soporte)"]
```
