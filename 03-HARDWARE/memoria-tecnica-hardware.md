# 💻 Memoria Técnica de Hardware — NEXA Marketing & Consulting

## 1. Introducción

En este documento se detalla el estudio, selección y justificación del hardware necesario para la infraestructura de **NEXA Marketing & Consulting**. 

Como técnicos de sistemas, el objetivo no es comprar el equipo más caro para todos, sino **optimizar el presupuesto** dotando a cada departamento de las herramientas exactas que necesita para su carga de trabajo. Además, se prioriza la **tolerancia a fallos** y la disponibilidad en el equipamiento crítico (servidores y red).

---

## 2. Estaciones de Trabajo (PCs de empleados)

Se han definido tres perfiles de hardware distintos dependiendo del departamento.

### 2.1. Perfil 1: Alto Rendimiento (Departamento de Marketing)
Los 3 empleados de Marketing utilizan software pesado de diseño gráfico, renderizado y edición de vídeo (Suite Adobe, Premiere, Illustrator). Necesitan capacidad de procesamiento en paralelo y aceleración gráfica.

* **Procesador (CPU):** AMD Ryzen 7 7700X (8 núcleos, 16 hilos). Ideal para multitarea pesada.
* **Memoria RAM:** 32 GB DDR5 a 6000 MHz. Permite tener múltiples proyectos pesados abiertos en Photoshop y Premiere sin usar la memoria virtual del disco.
* **Tarjeta Gráfica (GPU):** NVIDIA RTX 4060 Ti 8GB. Necesaria para aprovechar la aceleración por hardware (CUDA) al renderizar vídeos.
* **Almacenamiento:** SSD 1 TB M.2 NVMe PCIe 4.0. Ofrece velocidades de lectura/escritura de hasta 7000 MB/s, vital para mover archivos de vídeo 4K.
* **Monitor:** 27" Panel IPS resolución 4K. El panel IPS es obligatorio para diseño gráfico porque reproduce los colores de forma 100% fiel a la realidad (sRGB).

### 2.2. Perfil 2: Técnico (Departamento de IT)
Los 2 empleados de IT necesitan equipos capaces de ejecutar varias máquinas virtuales simultáneamente (VirtualBox, VMware) para probar configuraciones antes de pasarlas a producción, así como administrar contenedores Docker.

* **Procesador (CPU):** Intel Core i5-13600K (14 núcleos). Muchos núcleos para asignar a las distintas máquinas virtuales.
* **Memoria RAM:** 32 GB DDR5. La virtualización consume mucha RAM; con 32 GB se pueden levantar 3-4 servidores virtuales ligeros sin problema.
* **Tarjeta Gráfica (GPU):** Gráfica integrada Intel UHD 770. No necesitan aceleración 3D, por lo que ahorramos presupuesto aquí.
* **Almacenamiento:** SSD 1 TB M.2 NVMe.
* **Monitores:** Doble monitor de 24" Panel IPS FHD. Trabajar con código, consolas de comandos y documentación al mismo tiempo requiere pantallas extendidas.

### 2.3. Perfil 3: Ofimática (Dirección, Contabilidad, RRHH, Recepción)
Estos 5 puestos realizan tareas de gestión, contabilidad (ERP), navegación web y correo electrónico (Office 365). Sus necesidades de hardware son muy básicas, por lo que buscaremos eficiencia y bajo coste.

* **Procesador (CPU):** Intel Core i3-12100 (4 núcleos) o AMD Ryzen 3. Más que suficiente para ofimática fluida.
* **Memoria RAM:** 16 GB DDR4 a 3200 MHz. 16 GB es el estándar actual para que Windows 11 y el navegador web con muchas pestañas funcionen sin lentitud.
* **Tarjeta Gráfica (GPU):** Integrada en el procesador.
* **Almacenamiento:** SSD 512 GB M.2 NVMe. Capacidad de sobra, ya que los archivos pesados y las copias de seguridad de la empresa se guardan en el servidor.
* **Monitor:** 24" Panel VA FHD.

---

## 3. Servidores (Centro de Datos local)

Para los dos servidores de la empresa (**Active Directory** y **Ubuntu Server**), no podemos usar piezas de ordenador estándar. Un servidor está encendido 24/7/365 y alberga los datos más críticos de la empresa.

Las especificaciones para ambos servidores serán las siguientes (Formato Rack 1U):

* **Procesador:** Intel Xeon E-2300 series. Los procesadores de la familia Xeon están fabricados para soportar cargas de trabajo continuas y tienen mayor memoria caché que los Intel Core convencionales.
* **Memoria RAM:** 32 GB DDR4 **ECC (Error-Correcting Code)**. 
  * *Justificación técnica:* La memoria ECC tiene un chip adicional que detecta y corrige automáticamente los errores de un solo bit en la memoria (causados por interferencias electromagnéticas). Esto evita los temidos "pantallazos azules" y garantiza que el servidor no se cuelgue.
* **Almacenamiento:** 2x SSD Enterprise 1 TB configurados en **RAID 1 (Espejo)**.
  * *Justificación técnica:* El RAID 1 escribe exactamente los mismos datos en los dos discos a la vez. Si uno de los discos sufre una avería mecánica o electrónica, el servidor sigue funcionando con el otro disco sin perder ni un solo byte de información ni un segundo de tiempo.
* **Fuente de alimentación:** Fuentes redundantes (2x 500W). Si una fuente se quema, la otra asume la carga inmediatamente sin que el servidor se apague.
* **Tarjetas de Red (NIC):** Doble puerto Gigabit Ethernet. Configurado en *Teaming/Bonding* (agrupación de enlaces) por si falla un cable, que siga habiendo conexión a la red.

---

## 4. Infraestructura del Cuarto de Comunicaciones (Rack)

Para alojar los equipos de red (configurados en Packet Tracer) y los servidores, se requiere la siguiente infraestructura física de hardware:

### 4.1. Armario Rack
* **Rack de 19 pulgadas y 12U de altura.** Cerrado con llave para evitar manipulaciones.
* Se instalará un **Patch Panel (Panel de parcheo)** en la parte superior. El cableado estructurado que viene por las paredes desde las rosetas de los PCs terminará en la parte trasera del patch panel. Por delante, se usarán cables cortos (latiguillos) para conectar el patch panel a los switches. Esto evita que el movimiento de cables rompa los conectores de los switches.

### 4.2. Protección Eléctrica: SAI / UPS
Se instalará un **SAI (Sistema de Alimentación Ininterrumpida)** de 1500 VA (Voltio-Amperios) en la parte inferior del Rack.

* *Justificación técnica:* El SAI es esencialmente una batería gigante. Cumple dos funciones vitales:
  1. **Regulación de voltaje:** Protege a los equipos de red y servidores contra picos de tensión y cortocircuitos.
  2. **Respaldo de batería:** Si hay un apagón en la oficina, el SAI mantiene los servidores encendidos durante unos 15-20 minutos. Esto da tiempo suficiente para que un script apague los sistemas operativos de los servidores de forma limpia y ordenada, evitando que se corrompan las bases de datos por un corte de energía brusco.

---

## 5. Conclusión

Con esta elección de hardware, NEXA Marketing & Consulting asegura que sus empleados de diseño no sufran "cuellos de botella" al trabajar, mientras ahorra costes significativos en los departamentos ofimáticos. A nivel de infraestructura, la inversión en memoria ECC, arreglos RAID 1 y sistemas SAI garantiza la continuidad del negocio y la integridad de los datos ante posibles fallos de hardware o eléctricos.
