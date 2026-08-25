# Subnetting y VLSM (Máscaras de Subred de Longitud Variable)

En este documento detallaremos los fundamentos matemáticos y conceptuales del subnetting y VLSM aplicados a nuestra topología de NEXA Marketing & Consulting.

## ¿Qué es el Subnetting?

El subnetting (o creación de subredes) es el proceso de dividir una red IP lógica en múltiples subredes lógicas más pequeñas. Esto se logra "tomando prestados" bits de la porción de host de una dirección IP y utilizándolos como bits de red.

## ¿Por qué usamos Subnetting?

- **Rendimiento de la red:** Reduce el tamaño de los dominios de broadcast, mejorando el tráfico.
- **Seguridad:** Permite aislar los departamentos y aplicar políticas (ACLs).
- **Organización:** Refleja la estructura física y organizativa de la empresa.
- **Conservación de direcciones IP:** Evita el desperdicio de direcciones IP.

## FLSM vs VLSM

- **FLSM (Fixed Length Subnet Mask):** Todas las subredes resultantes tienen la misma máscara de subred y, por lo tanto, el mismo número de hosts. Esto causa un gran desperdicio si una subred necesita 50 hosts y otra solo 2.
- **VLSM (Variable Length Subnet Mask):** Permite dividir el espacio de red en subredes de diferentes tamaños. Una subred puede tener una máscara /25 y otra una /30, optimizando al máximo el direccionamiento.

## Metodología para Calcular VLSM

1. Identificar la dirección de red base y su prefijo.
2. Hacer un inventario del número de hosts requeridos por cada subred.
3. Ordenar las subredes de **mayor a menor** número de hosts.
4. Para cada subred, calcular la cantidad de bits de host ($n$) necesarios usando la fórmula: $2^n - 2 \ge \text{Hosts requeridos}$.
5. Determinar la nueva máscara (32 - $n$).
6. Calcular la dirección de red, el rango utilizable y la dirección de broadcast, sumar el tamaño del bloque lógico, y utilizar la siguiente dirección disponible para la siguiente subred.

## Representación Binaria

Ejemplo para la red /28 (VLAN 80, Invitados):
- Máscara /28: `11111111.11111111.11111111.11110000` (255.255.255.240)
- Tamaño del bloque (salto lógico): $2^4 = 16$.
- Rango: de `0` a `15`. (Red: 0, Gateway: 1, Broadcast: 15).

Ejemplo para la red /30 (VLAN 10, Dirección):
- Máscara /30: `11111111.11111111.11111111.11111100` (255.255.255.252)
- Tamaño del bloque: $2^2 = 4$.

## Ejercicios Prácticos para el Estudiante

1. **Ejercicio 1:** Tienes la red `172.16.0.0/16`. Necesitas crear 4 subredes: 1000 hosts, 500 hosts, 100 hosts y 2 hosts. Calcula las direcciones de red con VLSM.
2. **Ejercicio 2:** Dada la dirección `192.168.10.0/24`, diseña VLSM para 3 sucursales que requieren 60, 30 y 14 hosts respectivamente.
3. **Ejercicio 3:** ¿Cuál es la máscara de subred (en notación decimal) para una red /27 y cuántos hosts utilizables proporciona?
