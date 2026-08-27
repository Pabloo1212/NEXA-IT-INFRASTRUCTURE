# Justificación de Componentes de Hardware

La asignación de hardware en NEXA Marketing & Consulting se ha diseñado bajo el principio de coste-eficiencia, otorgando a cada departamento las herramientas exactas para su carga de trabajo. 

## Tabla Comparativa Global

| Departamento | Gama | CPU | RAM | Almacenamiento | GPU | Monitores |
|--------------|------|-----|-----|----------------|-----|-----------|
| **IT** | Extrema | Ryzen 9 7900X | 64GB DDR5 | 1TB NVMe + 1TB NVMe | RTX 4060 | 2x 27" FHD |
| **Marketing** | Alta | Ryzen 7 7700X | 32GB DDR5 | 1TB NVMe + 2TB HDD | RTX 4060 | 1x 27" 4K |
| **Dirección** | Media-Alta | Core i5-13400 | 16GB DDR4 | 512GB NVMe | Integrada | 1x 27" FHD |
| **Contabilidad**| Media | Core i5-13400 | 16GB DDR4 | 512GB NVMe | Integrada | 1x 24" FHD |
| **RRHH** | Media | Core i5-13400 | 16GB DDR4 | 512GB NVMe | Integrada | 1x 24" FHD |
| **Recepción** | Básica | Core i3-13100 | 16GB DDR4 | 256GB NVMe | Integrada | 1x 22" FHD |

---

## Análisis por Perfil de Carga de Trabajo

### Marketing: La necesidad de GPU dedicada y 4K
El equipo de Marketing requiere aceleración de hardware por GPU (CUDA/OptiX) para renderizado rápido en programas como Adobe Premiere Pro o After Effects. La **NVIDIA RTX 4060** ofrece esta capacidad sin incurrir en costes de gamas empresariales. Además, el **monitor 27" IPS 4K** es crítico para garantizar precisión de color (gama sRGB/DCI-P3) al diseñar material gráfico.

### IT: Memoria extrema y multitarea
Los administradores de sistemas levantan habitualmente máquinas virtuales de prueba locales (VirtualBox/Hyper-V) y contenedores Docker para replicar los entornos de los servidores. Esto consume ingentes cantidades de memoria, justificando los **64 GB de RAM**. El **doble monitor** es un estándar en IT para separar terminales de código y consolas de monitorización.

### Contabilidad, RRHH y Dirección: Ofimática avanzada
Estos tres departamentos tienen perfiles similares: procesamiento de textos, hojas de cálculo complejas y software de gestión web/local. Un **Intel Core i5-13400** con **16 GB de RAM** es el punto dulce de rendimiento; garantiza que el equipo tenga una vida útil de 5 a 7 años sin lentitud. Las GPUs dedicadas serían un desperdicio económico, bastando con los gráficos integrados. Dirección recibe un monitor más grande (27") por ergonomía y jerarquía.

### Recepción: Eficiencia básica
El puesto de recepción solo maneja centralita web y correo. Un **Intel Core i3** con un SSD de 256 GB es más que suficiente, priorizando un factor de forma muy pequeño (Micro ATX compacto) para no invadir el mostrador de bienvenida.

---

## Decisiones Tecnológicas Transversales

### Memoria: DDR4 vs DDR5
- **DDR5:** Se ha reservado para las plataformas de alto rendimiento (Marketing e IT) donde el ancho de banda adicional (5600 MHz) impacta directamente en la velocidad de renderizado y las operaciones de bases de datos locales/máquinas virtuales.
- **DDR4:** Para ofimática (Contabilidad, RRHH, etc.), DDR4 (3200 MHz) sigue siendo el estándar más lógico. La diferencia de rendimiento en Excel o Word frente a DDR5 es imperceptible, pero el ahorro económico en la placa base y los módulos de memoria es sustancial.

### Almacenamiento: NVMe vs SATA SSD
Todos los equipos principales arrancan desde unidades **M.2 NVMe PCIe**. Las velocidades de los NVMe (hasta 7000 MB/s en PCIe 4.0) aplastan a los SSD SATA tradicionales (500 MB/s). Esto garantiza arranques de Windows en segundos y apertura instantánea de aplicaciones, lo que reduce la fricción diaria del usuario. Para Marketing, se añade un HDD secundario por el alto volumen y peso de los archivos de video.

### Sistema Operativo: Windows 11 Pro
La edición **Pro** es un requisito **no negociable** en este entorno corporativo por dos razones fundamentales:
1. **Unión a Dominio (Domain Join):** La edición Home no permite conectar los equipos al Directorio Activo (Active Directory) del servidor Windows Server (DC01).
2. **BitLocker:** Permite encriptar los discos duros, un requerimiento esencial de seguridad para cumplir con el RGPD (sobre todo en RRHH y Contabilidad).
