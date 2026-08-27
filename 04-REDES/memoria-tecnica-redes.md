# 🌐 Infraestructura de Red — NEXA Marketing & Consulting

## 1. Introducción

En este apartado del proyecto he diseñado y configurado desde cero la infraestructura de red de la empresa ficticia **NEXA Marketing & Consulting**, una PYME de 10 empleados repartidos en 6 departamentos. Todo el montaje lo he realizado en **Cisco Packet Tracer**, simulando una red corporativa real con segmentación por VLANs, direccionamiento IPv4 mediante VLSM y enrutamiento inter-VLAN.

La idea es que cada departamento tenga su propia red aislada para mayor seguridad y organización, pero que al mismo tiempo todos puedan acceder a los servidores de la empresa y comunicarse cuando sea necesario. Esto es exactamente lo que se haría en una empresa real.

---

## 2. Diseño de la topología

### 2.1. Dispositivos utilizados

He utilizado los siguientes equipos en Packet Tracer:

| Dispositivo | Nombre | Función |
|:---|:---|:---|
| Router ISR 4331 | `ROUTER-NEXA` | Enrutamiento inter-VLAN (Router-on-a-Stick), DHCP |
| Switch Capa 2 | `SWITCH-CORE` | Switch central que conecta los dos switches de acceso, los servidores y el router |
| Switch Capa 2 | `SWITCH-1` | Switch de acceso para Dirección, Recepción y Marketing |
| Switch Capa 2 | `SWITCH-2` | Switch de acceso para Contabilidad, IT, RRHH e Invitados (Wi-Fi) |
| Server-PT | `SERVER ACTIVE DIRECTORY Y DNS` | Controlador de dominio y servidor DNS |
| Server-PT | `SERVER UBUNTU` | Servidor de base de datos (MySQL) y aplicaciones (Docker) |
| AccessPoint-PT | `AP-INVITADOS` | Punto de acceso Wi-Fi para la red de invitados |
| 10x PC-PT | PCs de los empleados | Estaciones de trabajo por departamento |
| Laptop-PT + Smartphone-PT | Dispositivos de invitados | Conectados por Wi-Fi al Access Point |

### 2.2. ¿Por qué esta estructura?

He optado por una topología jerárquica con un **switch central (SWITCH-CORE)** y **dos switches de acceso**, uno a cada lado. La razón es sencilla: si conecto todo a un solo switch, cuando la empresa crezca se me quedaría sin puertos y sería un caos de cables. Con esta estructura, si mañana el departamento de Marketing contrata a 3 personas más, solo tengo que añadir sus PCs al SWITCH-1 sin tocar nada del resto de la red.

Los dos servidores los he conectado directamente al SWITCH-CORE porque son recursos compartidos por toda la empresa. No tiene sentido que estén en un switch de acceso de un departamento concreto.

### 2.3. Conexiones físicas (interfaces y cableado)

Todos los cables utilizados son de **cobre directo (Copper Straight-Through)**. A continuación detallo cada conexión con sus interfaces exactas:

**Enlaces troncales (Trunk) entre switches y router:**

| Origen | Interfaz origen | Interfaz destino | Destino |
|:---|:---|:---|:---|
| SWITCH-1 | GigabitEthernet 1/0/1 | GigabitEthernet 1/0/2 | SWITCH-CORE |
| SWITCH-2 | GigabitEthernet 1/0/1 | GigabitEthernet 1/0/3 | SWITCH-CORE |
| SWITCH-CORE | GigabitEthernet 1/0/1 | GigabitEthernet 0/0/0 | ROUTER-NEXA |

**Conexiones de los PCs en SWITCH-1:**

| Interfaz del Switch | Dispositivo | Departamento | VLAN |
|:---|:---|:---|:---|
| GigabitEthernet 1/0/2 | PC-DIR-01 | Dirección | VLAN 10 |
| GigabitEthernet 1/0/3 | PC-REC-01 | Recepción | VLAN 20 |
| GigabitEthernet 1/0/4 | PC-MKT-01 | Marketing | VLAN 30 |
| GigabitEthernet 1/0/5 | PC-MKT-03 | Marketing | VLAN 30 |
| GigabitEthernet 1/0/6 | PC-MKT-02 | Marketing | VLAN 30 |

**Conexiones de los PCs en SWITCH-2:**

| Interfaz del Switch | Dispositivo | Departamento | VLAN |
|:---|:---|:---|:---|
| GigabitEthernet 1/0/2 | PC-CON-01 | Contabilidad | VLAN 40 |
| GigabitEthernet 1/0/3 | PC-CON-02 | Contabilidad | VLAN 40 |
| GigabitEthernet 1/0/4 | PC-RRHH-01 | RRHH | VLAN 60 |
| GigabitEthernet 1/0/5 | PC-IT-02 | IT | VLAN 50 |
| GigabitEthernet 1/0/6 | PC-IT-01 | IT | VLAN 50 |
| GigabitEthernet 1/0/7 | AP-INVITADOS | Invitados (Wi-Fi) | VLAN 80 |

**Conexiones de servidores en SWITCH-CORE:**

| Interfaz del Switch | Dispositivo | VLAN |
|:---|:---|:---|
| GigabitEthernet 1/0/20 | SERVER ACTIVE DIRECTORY Y DNS | VLAN 70 |
| GigabitEthernet 1/0/21 | SERVER UBUNTU | VLAN 70 |

**Conexiones inalámbricas:**

| Dispositivo | Conectado a | Tipo de conexión |
|:---|:---|:---|
| Laptop0 | AP-INVITADOS | Wi-Fi |
| Smartphone0 | AP-INVITADOS | Wi-Fi |

---

## 3. Diseño de VLANs

### 3.1. ¿Qué son las VLANs y por qué las uso?

Las VLANs (Virtual Local Area Networks) permiten dividir una red física en varias redes lógicas independientes. Es como tener varios switches virtuales dentro de uno solo. Cada departamento de NEXA tiene su propia VLAN, lo que consigue dos cosas fundamentales:

1. **Seguridad y rendimiento:** El tráfico interno de cada departamento queda aislado dentro de su VLAN. Esto significa que si Marketing está descargando archivos pesados de diseño, ese tráfico no inunda ni ralentiza la red de Contabilidad. Además, nadie puede "espiar" pasivamente el tráfico de otro departamento con herramientas de captura de paquetes, porque los broadcasts no se comparten entre VLANs. Sin embargo, cuando un empleado necesita enviar datos activamente a otro departamento o acceder a los servidores, la comunicación se produce sin problema a través del router (gracias al Router-on-a-Stick que configuramos más adelante).
2. **Organización:** Si hay un problema en la red de Marketing (por ejemplo, un virus o una tormenta de broadcasts), solo afecta a su VLAN y no tumba toda la empresa.

### 3.2. Asignación de VLANs

He asignado una VLAN por cada departamento, más una para los servidores y otra para los invitados:

| VLAN ID | Nombre | Justificación |
|:---|:---|:---|
| VLAN 10 | DIRECCIÓN | Red del Director General. Separada por confidencialidad de las decisiones empresariales |
| VLAN 20 | RECEPCIÓN | Red de la recepcionista. Aislada porque atiende visitas externas y maneja la centralita |
| VLAN 30 | MARKETING | Red de los 3 diseñadores/creativos. Necesitan mucho ancho de banda por los archivos multimedia |
| VLAN 40 | CONTABILIDAD | Red de los 2 contables. Aislada por la sensibilidad de los datos fiscales y nóminas |
| VLAN 50 | IT | Red de los 2 administradores de sistemas. Necesitan acceso a toda la infraestructura para dar soporte |
| VLAN 60 | RRHH | Red de la responsable de RRHH. Maneja datos personales de los empleados (protección de datos) |
| VLAN 70 | SERVIDORES | Red exclusiva para los dos servidores (AD/DNS y Ubuntu). Aislada para proteger los servicios críticos |
| VLAN 80 | INVITADOS | Red Wi-Fi para visitantes. Completamente aislada de la red interna de la empresa |

---

## 4. Direccionamiento IPv4 con VLSM

### 4.1. ¿Qué es VLSM y por qué lo uso?

VLSM (Variable Length Subnet Mask) es una técnica que permite dividir una red en subredes de **distintos tamaños** según las necesidades reales de cada departamento. A diferencia de FLSM (donde todas las subredes son iguales), con VLSM aprovecho mejor las direcciones IP disponibles porque doy a cada departamento solo el espacio que necesita, ni más ni menos.

### 4.2. Red base asignada

La dirección de red de partida es: **192.168.0.0/24**

Esto me da un total de **256 direcciones IP** (desde la 192.168.0.0 hasta la 192.168.0.255). Con VLSM, voy a repartir esas 256 direcciones entre las 8 subredes que necesito.

### 4.3. Cálculo del número de hosts por subred

Para calcular correctamente el tamaño de cada subred, no basta con contar los ordenadores. A los dispositivos que voy a conectar (PCs, servidores, móviles...) **siempre les tengo que sumar 3 direcciones obligatorias** que se "pierden":

- **1 dirección para la red** (identifica la subred, no se puede asignar a ningún equipo).
- **1 dirección para el broadcast** (dirección de difusión, tampoco se puede usar).
- **1 dirección para la puerta de enlace** (la IP de la subinterfaz del router, que también ocupa un hueco).

| VLAN | Departamento | Dispositivos | + Gateway | + Red + Broadcast | **Total IPs necesarias** |
|:---|:---|:---|:---|:---|:---|
| 80 | Invitados | 10 | +1 | +2 | **13** |
| 70 | Servidores | 5 | +1 | +2 | **8** |
| 30 | Marketing | 5 | +1 | +2 | **8** |
| 40 | Contabilidad | 4 | +1 | +2 | **7** |
| 50 | IT | 4 | +1 | +2 | **7** |
| 10 | Dirección | 2 | +1 | +2 | **5** |
| 20 | Recepción | 2 | +1 | +2 | **5** |
| 60 | RRHH | 2 | +1 | +2 | **5** |

### 4.4. Elección de la máscara de subred

Con la fórmula **2^n ≥ Total IPs necesarias** (donde n es el número de bits para hosts), calculo qué tamaño de bloque necesito:

- **Invitados** necesita 13 IPs → 2^3 = 8 (no caben) → 2^4 = **16 IPs** → Máscara **/28**
- **Servidores, Marketing, Contabilidad e IT** necesitan 7-8 IPs → 2^3 = 8 (caben justo) → pero como 8 = 8, no queda margen → 2^4 = **16 IPs** → Máscara **/28** (para tener margen de crecimiento)
- **Dirección, Recepción y RRHH** necesitan 5 IPs → 2^3 = **8 IPs** → Máscara **/29**

> **Nota importante sobre el orden:** En VLSM siempre se asignan primero las subredes más grandes (las que necesitan más hosts) y se va hacia las más pequeñas. Esto evita que queden "huecos" inutilizables entre las subredes.

### 4.5. Tabla de direccionamiento VLSM completa

| # | VLAN | Máscara de Subred | Dirección de Red | Puerta de Enlace | Rango IPs Útiles | Broadcast |
|:---:|:---|:---|:---|:---|:---|:---|
| 1 | 80 Invitados | 255.255.255.240 (/28) | 192.168.0.0 | 192.168.0.1 | 192.168.0.2 - 192.168.0.14 | 192.168.0.15 |
| 2 | 70 Servidores | 255.255.255.240 (/28) | 192.168.0.16 | 192.168.0.17 | 192.168.0.18 - 192.168.0.30 | 192.168.0.31 |
| 3 | 30 Marketing | 255.255.255.240 (/28) | 192.168.0.32 | 192.168.0.33 | 192.168.0.34 - 192.168.0.46 | 192.168.0.47 |
| 4 | 40 Contabilidad | 255.255.255.240 (/28) | 192.168.0.48 | 192.168.0.49 | 192.168.0.50 - 192.168.0.62 | 192.168.0.63 |
| 5 | 50 IT | 255.255.255.240 (/28) | 192.168.0.64 | 192.168.0.65 | 192.168.0.66 - 192.168.0.78 | 192.168.0.79 |
| 6 | 10 Dirección | 255.255.255.248 (/29) | 192.168.0.80 | 192.168.0.81 | 192.168.0.82 - 192.168.0.86 | 192.168.0.87 |
| 7 | 20 Recepción | 255.255.255.248 (/29) | 192.168.0.88 | 192.168.0.89 | 192.168.0.90 - 192.168.0.94 | 192.168.0.95 |
| 8 | 60 RRHH | 255.255.255.248 (/29) | 192.168.0.96 | 192.168.0.97 | 192.168.0.98 - 192.168.0.102 | 192.168.0.103 |

**Resultado del VLSM:**
- Direcciones totales consumidas: **104** (de la .0 a la .103)
- Direcciones libres para futuro crecimiento: **152** (de la .104 a la .255)
- Esto demuestra que VLSM es mucho más eficiente que FLSM, ya que si hubiera usado subredes iguales de /28 para las 8 VLANs, habría gastado 128 direcciones en vez de 104.

### 4.6. Cómo se leen las subredes (ejemplo práctico)

Voy a explicar cómo se lee la subred de la **VLAN 30 (Marketing)** para que quede claro:

- **Dirección de red (192.168.0.32):** Es el identificador de la subred. No se le puede asignar a ningún equipo. Sirve para que los routers y switches sepan que "esta subred existe".
- **Puerta de enlace (192.168.0.33):** Es la primera IP útil del rango y se la he asignado a la subinterfaz del router (`GigabitEthernet 0/0/0.30`). Es la "puerta de salida" que usan los PCs de Marketing cuando quieren comunicarse con otra VLAN o con Internet.
- **Rango de IPs útiles (192.168.0.34 - 192.168.0.46):** Son las IPs que se pueden repartir a los ordenadores de Marketing. En nuestro caso, PC-MKT-01 recibirá la .34, PC-MKT-02 la .35 y PC-MKT-03 la .36 (asignadas por DHCP).
- **Broadcast (192.168.0.47):** Es la dirección de difusión. Cuando un equipo envía un mensaje a esta IP, le llega a todos los dispositivos de esa subred. Tampoco se puede asignar a un equipo.

---

## 5. Configuración de los equipos

### 5.1. Configuración básica de seguridad (Router y 3 Switches)

Antes de tocar nada de red, lo primero que he hecho en los 4 dispositivos de red (el router y los 3 switches) ha sido aplicar una **configuración básica de seguridad**. Esto es una buena práctica profesional que se aplica siempre en cualquier entorno real:

```
enable
configure terminal

hostname [NOMBRE-DEL-EQUIPO]
no ip domain-lookup

enable secret cisco

line console 0
password cisco
login
exit

line vty 0 4
password cisco
login
exit

service password-encryption
banner motd # ACCESO RESTRINGIDO - SOLO PERSONAL AUTORIZADO DE NEXA #
```

**¿Qué hace cada comando y por qué lo he puesto?**

| Comando | Qué hace | Por qué es importante |
|:---|:---|:---|
| `hostname` | Le pone un nombre al equipo | Para identificar rápidamente en qué dispositivo estoy trabajando cuando administro la red |
| `no ip domain-lookup` | Desactiva la búsqueda automática de nombres de dominio | Si me equivoco al escribir un comando, el equipo intenta buscarlo como si fuera una dirección web y se queda "congelado" durante 30 segundos. Este comando evita eso |
| `enable secret cisco` | Pone una contraseña cifrada para entrar al modo privilegiado | Sin esto, cualquiera que tenga acceso físico al equipo podría entrar al modo de administración y cambiar la configuración |
| `line console 0` + `password` + `login` | Pone contraseña en el puerto de consola | Protege el acceso físico por cable de consola. Si alguien conecta un cable al puerto de consola del switch, le pedirá contraseña |
| `line vty 0 4` + `password` + `login` | Pone contraseña en las líneas virtuales (acceso remoto) | Protege el acceso por red (Telnet/SSH). Sin esto, cualquiera podría conectarse remotamente |
| `service password-encryption` | Cifra todas las contraseñas en el archivo de configuración | Si alguien ejecuta `show running-config`, las contraseñas aparecerán cifradas en vez de en texto plano |
| `banner motd` | Muestra un mensaje de advertencia al conectarse | Es un requisito legal en muchas empresas. Advierte que el acceso no autorizado está prohibido |

### 5.2. Acceso seguro por SSH

Además de la configuración básica, he configurado el **acceso remoto por SSH** en los 4 dispositivos. SSH (Secure Shell) cifra toda la comunicación, a diferencia de Telnet que envía las contraseñas en texto plano:

```
ip domain-name nexa.local
username admin privilege 15 secret cisco
crypto key generate rsa
1024

line vty 0 4
transport input ssh
login local
```

**¿Qué hace cada comando?**

| Comando | Qué hace | Por qué |
|:---|:---|:---|
| `ip domain-name nexa.local` | Define el nombre de dominio de la empresa | Es obligatorio para poder generar las claves criptográficas de SSH. Sin dominio, el comando `crypto key generate rsa` da error |
| `username admin privilege 15 secret cisco` | Crea un usuario local con privilegios máximos | En vez de una contraseña genérica, ahora el equipo pide usuario y contraseña. El nivel 15 es el máximo de administración |
| `crypto key generate rsa` + `1024` | Genera las claves de cifrado RSA de 1024 bits | Estas claves son las que cifran la conexión SSH. Sin ellas, SSH no funciona. He elegido 1024 bits porque es el mínimo recomendado para SSHv2 |
| `transport input ssh` | Solo permite conexiones SSH (bloquea Telnet) | Telnet envía todo sin cifrar. Al forzar SSH, garantizo que nadie pueda interceptar las contraseñas en la red |
| `login local` | Usa la base de datos de usuarios locales para autenticar | En vez de la contraseña simple de la línea VTY, ahora pide el usuario "admin" que hemos creado |

### 5.3. Creación de VLANs en los 3 Switches

He creado las 8 VLANs en **los tres switches** (SWITCH-CORE, SWITCH-1 y SWITCH-2). Es necesario crearlas en todos para que cuando un paquete etiquetado con una VLAN pase por un enlace trunk, el switch receptor sepa de qué VLAN se trata:

```
vlan 10
name DIRECCION
exit

vlan 20
name RECEPCION
exit

vlan 30
name MARKETING
exit

vlan 40
name CONTABILIDAD
exit

vlan 50
name IT
exit

vlan 60
name RRHH
exit

vlan 70
name SERVIDORES
exit

vlan 80
name INVITADOS
exit
```

### 5.4. Configuración de enlaces troncales (Trunk)

Los enlaces **trunk** son los "pasillos" por donde pasan los paquetes de todas las VLANs etiquetados entre switches y hacia el router. Sin trunks, las VLANs solo funcionarían dentro de un único switch.

He configurado el comando `switchport trunk allowed vlan` para limitar explícitamente qué VLANs pueden pasar por cada trunk. Esto es una buena práctica de seguridad: si mañana alguien crea una VLAN 99 por error, no pasará por los trunks a menos que yo la añada manualmente.

**SWITCH-CORE** (3 enlaces trunk: uno al router y uno a cada switch de acceso):

```
interface GigabitEthernet 1/0/1
switchport mode trunk
switchport trunk allowed vlan 10,20,30,40,50,60,70,80
exit

interface GigabitEthernet 1/0/2
switchport mode trunk
switchport trunk allowed vlan 10,20,30,40,50,60,70,80
exit

interface GigabitEthernet 1/0/3
switchport mode trunk
switchport trunk allowed vlan 10,20,30,40,50,60,70,80
exit
```

**SWITCH-1** (1 enlace trunk hacia el SWITCH-CORE):

```
interface GigabitEthernet 1/0/1
switchport mode trunk
switchport trunk allowed vlan 10,20,30,40,50,60,70,80
exit
```

**SWITCH-2** (1 enlace trunk hacia el SWITCH-CORE):

```
interface GigabitEthernet 1/0/1
switchport mode trunk
switchport trunk allowed vlan 10,20,30,40,50,60,70,80
exit
```

### 5.5. Configuración de puertos de acceso (Access)

Los puertos de **acceso** son donde se conectan los dispositivos finales (PCs, servidores, Access Point). A diferencia de un trunk, un puerto de acceso solo pertenece a **una única VLAN**. Cuando un PC envía un paquete, el switch le "pone la etiqueta" de su VLAN automáticamente.

**SWITCH-1** (Dirección, Recepción y Marketing):

```
interface GigabitEthernet 1/0/2
switchport mode access
switchport access vlan 10
description PC-DIR-01
exit

interface GigabitEthernet 1/0/3
switchport mode access
switchport access vlan 20
description PC-REC-01
exit

interface GigabitEthernet 1/0/4
switchport mode access
switchport access vlan 30
description PC-MKT-01
exit

interface GigabitEthernet 1/0/5
switchport mode access
switchport access vlan 30
description PC-MKT-03
exit

interface GigabitEthernet 1/0/6
switchport mode access
switchport access vlan 30
description PC-MKT-02
exit
```

**SWITCH-2** (Contabilidad, IT, RRHH e Invitados):

```
interface GigabitEthernet 1/0/2
switchport mode access
switchport access vlan 40
description PC-CON-01
exit

interface GigabitEthernet 1/0/3
switchport mode access
switchport access vlan 40
description PC-CON-02
exit

interface GigabitEthernet 1/0/4
switchport mode access
switchport access vlan 60
description PC-RRHH-01
exit

interface GigabitEthernet 1/0/5
switchport mode access
switchport access vlan 50
description PC-IT-02
exit

interface GigabitEthernet 1/0/6
switchport mode access
switchport access vlan 50
description PC-IT-01
exit

interface GigabitEthernet 1/0/7
switchport mode access
switchport access vlan 80
description AP-INVITADOS
exit
```

**SWITCH-CORE** (Servidores):

```
interface GigabitEthernet 1/0/20
switchport mode access
switchport access vlan 70
description SERVER-AD-DNS
exit

interface GigabitEthernet 1/0/21
switchport mode access
switchport access vlan 70
description SERVER-UBUNTU
exit
```

### 5.6. Router-on-a-Stick (Enrutamiento Inter-VLAN)

Este es el paso más importante de toda la configuración de red. Por defecto, las VLANs están **completamente aisladas** entre sí: un PC de Marketing no puede hablar con un PC de Contabilidad ni con los servidores. Las VLANs solo funcionan en Capa 2 (direcciones MAC), y para pasar tráfico entre redes distintas necesitamos un dispositivo de **Capa 3** (que entienda de direcciones IP).

He utilizado la técnica **Router-on-a-Stick**, que consiste en lo siguiente:

- Se conecta **un único cable** desde el SWITCH-CORE al ROUTER-NEXA.
- Ese puerto se configura como **trunk** en el switch (ya lo hicimos en el apartado anterior).
- En el router, la interfaz física (`GigabitEthernet 0/0/0`) se enciende **sin asignarle ninguna IP**. Solo sirve como "tubo" por el que pasan las tramas etiquetadas.
- Dentro de esa interfaz física, se crean **subinterfaces virtuales** (una por cada VLAN). Cada subinterfaz recibe la IP de la **puerta de enlace** de esa VLAN (sacada directamente de la tabla VLSM).
- El comando `encapsulation dot1Q [número de VLAN]` le dice al router: "Los paquetes que lleguen con la etiqueta de esta VLAN, los proceso yo en esta subinterfaz".

De esta forma, cuando un PC de Marketing quiere enviar algo a un servidor, el paquete viaja así:
1. El PC lo manda a su puerta de enlace (la subinterfaz .30 del router).
2. El router mira la IP de destino, ve que pertenece a la VLAN 70 (Servidores).
3. El router reenvía el paquete por la subinterfaz .70 hacia el servidor.

Todo esto ocurre en milisegundos y de forma totalmente transparente para el usuario.

```
interface GigabitEthernet 0/0/0
no shutdown
exit

interface GigabitEthernet 0/0/0.10
description GATEWAY-DIRECCION
encapsulation dot1Q 10
ip address 192.168.0.81 255.255.255.248
exit

interface GigabitEthernet 0/0/0.20
description GATEWAY-RECEPCION
encapsulation dot1Q 20
ip address 192.168.0.89 255.255.255.248
exit

interface GigabitEthernet 0/0/0.30
description GATEWAY-MARKETING
encapsulation dot1Q 30
ip address 192.168.0.33 255.255.255.240
exit

interface GigabitEthernet 0/0/0.40
description GATEWAY-CONTABILIDAD
encapsulation dot1Q 40
ip address 192.168.0.49 255.255.255.240
exit

interface GigabitEthernet 0/0/0.50
description GATEWAY-IT
encapsulation dot1Q 50
ip address 192.168.0.65 255.255.255.240
exit

interface GigabitEthernet 0/0/0.60
description GATEWAY-RRHH
encapsulation dot1Q 60
ip address 192.168.0.97 255.255.255.248
exit

interface GigabitEthernet 0/0/0.70
description GATEWAY-SERVIDORES
encapsulation dot1Q 70
ip address 192.168.0.17 255.255.255.240
exit

interface GigabitEthernet 0/0/0.80
description GATEWAY-INVITADOS
encapsulation dot1Q 80
ip address 192.168.0.1 255.255.255.240
exit
```

> **Nota:** Todas las IPs y máscaras de las subinterfaces coinciden exactamente con la columna "Puerta de Enlace" y "Máscara de Subred" de la tabla VLSM del apartado 4.5. No son números inventados: son el resultado directo de los cálculos de subnetting.

### 5.7. Direccionamiento IP estático de los servidores

Los servidores siempre llevan **IP estática** (fija, configurada a mano). Nunca se les pone DHCP porque si un servidor cambiara de IP al reiniciarse, todos los servicios que dependen de él (DNS, base de datos, Active Directory...) dejarían de funcionar.

He asignado las dos primeras IPs disponibles de la VLAN 70 (Servidores) después de la puerta de enlace:

**SERVER ACTIVE DIRECTORY Y DNS:**

| Campo | Valor | Justificación |
|:---|:---|:---|
| IP Address | 192.168.0.18 | Primera IP disponible de la VLAN 70 (después del gateway .17) |
| Subnet Mask | 255.255.255.240 | Máscara /28, correspondiente a la VLAN 70 en la tabla VLSM |
| Default Gateway | 192.168.0.17 | IP de la subinterfaz del router para la VLAN 70 |
| DNS Server | 192.168.0.18 | Se apunta a sí mismo porque él ES el servidor DNS de la empresa |

**SERVER UBUNTU:**

| Campo | Valor | Justificación |
|:---|:---|:---|
| IP Address | 192.168.0.19 | Segunda IP disponible de la VLAN 70 |
| Subnet Mask | 255.255.255.240 | Máscara /28, correspondiente a la VLAN 70 en la tabla VLSM |
| Default Gateway | 192.168.0.17 | IP de la subinterfaz del router para la VLAN 70 |
| DNS Server | 192.168.0.18 | Apunta al servidor Windows porque ese es el que tiene el servicio DNS |

> **¿Por qué el DNS Server del Ubuntu apunta al Windows (.18)?** Porque en la empresa solo hay un servidor DNS (el Windows Server). Si el servidor Ubuntu necesita resolver un nombre de dominio (por ejemplo, para descargar actualizaciones), tiene que preguntarle al que tiene la "guía telefónica" de la red, que es el Windows. Todos los equipos de NEXA apuntan siempre al .18 como DNS.

### 5.8. Servicio DHCP (Asignación automática de IPs)

En vez de ir ordenador por ordenador configurando la IP a mano (lo cual sería tedioso con 10 PCs y propenso a errores), he configurado el servicio **DHCP** directamente en el router. Cuando un PC se enciende y está configurado en modo DHCP, el router le asigna automáticamente: su IP, su máscara, su puerta de enlace y su servidor DNS.

**Paso 1: Excluir las IPs que ya están en uso**

Antes de crear las "bolsas" de IPs, es fundamental decirle al router qué direcciones **NO debe repartir** porque ya están asignadas manualmente. Si el DHCP repartiera una IP que ya tiene un servidor, se produciría un **conflicto de IP** y ambos equipos perderían la conexión:

```
ip dhcp excluded-address 192.168.0.1
ip dhcp excluded-address 192.168.0.17 192.168.0.19
ip dhcp excluded-address 192.168.0.33
ip dhcp excluded-address 192.168.0.49
ip dhcp excluded-address 192.168.0.65
ip dhcp excluded-address 192.168.0.81
ip dhcp excluded-address 192.168.0.89
ip dhcp excluded-address 192.168.0.97
```

| IP excluida | Motivo |
|:---|:---|
| 192.168.0.1 | Gateway de la VLAN 80 (subinterfaz del router) |
| 192.168.0.17 | Gateway de la VLAN 70 (subinterfaz del router) |
| 192.168.0.18 | IP fija del SERVER ACTIVE DIRECTORY Y DNS |
| 192.168.0.19 | IP fija del SERVER UBUNTU |
| 192.168.0.33 | Gateway de la VLAN 30 (subinterfaz del router) |
| 192.168.0.49 | Gateway de la VLAN 40 (subinterfaz del router) |
| 192.168.0.65 | Gateway de la VLAN 50 (subinterfaz del router) |
| 192.168.0.81 | Gateway de la VLAN 10 (subinterfaz del router) |
| 192.168.0.89 | Gateway de la VLAN 20 (subinterfaz del router) |
| 192.168.0.97 | Gateway de la VLAN 60 (subinterfaz del router) |

> **Nota:** El comando `ip dhcp excluded-address 192.168.0.17 192.168.0.19` excluye un rango completo (de la .17 a la .19, es decir, las 3 IPs). Es más cómodo que escribir 3 líneas separadas.

**Paso 2: Crear los pools DHCP (uno por cada VLAN de usuarios)**

Cada pool contiene tres datos que el router entregará a los PCs:
- `network`: La dirección de la subred y su máscara (sacada de la tabla VLSM).
- `default-router`: La puerta de enlace (la IP de la subinterfaz del router para esa VLAN).
- `dns-server`: La IP del servidor DNS de la empresa (siempre 192.168.0.18).

```
ip dhcp pool VLAN80-INVITADOS
network 192.168.0.0 255.255.255.240
default-router 192.168.0.1
dns-server 192.168.0.18
exit

ip dhcp pool VLAN30-MARKETING
network 192.168.0.32 255.255.255.240
default-router 192.168.0.33
dns-server 192.168.0.18
exit

ip dhcp pool VLAN40-CONTABILIDAD
network 192.168.0.48 255.255.255.240
default-router 192.168.0.49
dns-server 192.168.0.18
exit

ip dhcp pool VLAN50-IT
network 192.168.0.64 255.255.255.240
default-router 192.168.0.65
dns-server 192.168.0.18
exit

ip dhcp pool VLAN10-DIRECCION
network 192.168.0.80 255.255.255.248
default-router 192.168.0.81
dns-server 192.168.0.18
exit

ip dhcp pool VLAN20-RECEPCION
network 192.168.0.88 255.255.255.248
default-router 192.168.0.89
dns-server 192.168.0.18
exit

ip dhcp pool VLAN60-RRHH
network 192.168.0.96 255.255.255.248
default-router 192.168.0.97
dns-server 192.168.0.18
exit
```

> **¿Por qué no he creado un pool para la VLAN 70 (Servidores)?** Porque los servidores tienen IP estática configurada a mano. No tiene sentido crear una bolsa de DHCP para una subred en la que todos los equipos ya tienen IP fija.

### 5.9. Configuración de los PCs (DHCP)

En cada PC de Packet Tracer he ido a **Desktop → IP Configuration** y he marcado la opción **DHCP**. En cuestión de segundos, cada PC recibió automáticamente su configuración de red del router.

---

## 6. Verificación y pruebas

Para comprobar que toda la infraestructura funciona correctamente, he realizado las siguientes pruebas desde la consola de distintos PCs (Desktop → Command Prompt):

### 6.1. Prueba de conectividad dentro de la misma VLAN
Un PC de Marketing hace ping a otro PC de Marketing → **Exitoso (Reply)**. Esto confirma que la VLAN está bien configurada y los puertos de acceso funcionan.

### 6.2. Prueba de conectividad entre VLANs distintas
Un PC de Marketing hace ping a un PC de Contabilidad → **Exitoso (Reply)**. Esto confirma que el Router-on-a-Stick funciona correctamente y las subinterfaces están bien configuradas.

### 6.3. Prueba de acceso a servidores
Un PC de cualquier departamento hace ping al servidor Windows (.18) y al servidor Ubuntu (.19) → **Exitoso (Reply)**. Esto confirma que todos los departamentos pueden acceder a los recursos compartidos de la empresa.

### 6.4. Prueba de DHCP
Al marcar DHCP en cualquier PC, recibe automáticamente su IP, máscara, gateway y DNS → **Exitoso (DHCP request successful)**. Esto confirma que los pools de DHCP y las exclusiones están bien configurados.

---

## 7. Conclusiones

Con esta configuración, la empresa NEXA Marketing & Consulting tiene una red corporativa funcional con:

- **Segmentación por departamentos** mediante 8 VLANs, lo que garantiza la organización y el aislamiento del tráfico.
- **Direccionamiento IPv4 optimizado** mediante VLSM, aprovechando al máximo las 256 direcciones disponibles de la red 192.168.0.0/24.
- **Comunicación inter-VLAN** mediante Router-on-a-Stick, permitiendo que los empleados accedan a los servidores y a otros departamentos cuando sea necesario.
- **Asignación automática de IPs** mediante DHCP, facilitando la incorporación de nuevos empleados sin necesidad de configuración manual.
- **Seguridad básica** con contraseñas cifradas, acceso SSH y banner de advertencia en todos los dispositivos de red.
- **Servicio DNS centralizado** en el servidor Windows, preparando la infraestructura para la futura implementación de Active Directory.

La infraestructura queda preparada para futuras ampliaciones: con 152 direcciones IP libres, se podrían crear nuevos departamentos o ampliar los existentes sin necesidad de cambiar la red base.
