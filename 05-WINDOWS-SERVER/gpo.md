# Políticas de Grupo (GPOs)

## 1. GPO_Seguridad_General
- **Propósito**: Establecer la política base de seguridad para toda la organización.
- **Enlace**: UO `NEXA`
- **Configuraciones**:
  - Complejidad de contraseña habilitada, longitud mínima: 8 caracteres.
  - Bloqueo de cuenta: tras 5 intentos fallidos, bloqueo de 30 minutos.
  - Tiempo de espera de pantalla: 15 minutos de inactividad requiere contraseña.

## 2. GPO_Marketing
- **Propósito**: Entorno de trabajo para creativos.
- **Enlace**: UO `Marketing`
- **Configuraciones**:
  - Fondo de pantalla corporativo.
  - Unidad de red mapeada: `M:` apuntando a `\\SRV01\Marketing`.

## 3. GPO_Contabilidad
- **Propósito**: Entorno seguro y acceso a datos financieros.
- **Enlace**: UO `Contabilidad`
- **Configuraciones**:
  - Unidad de red mapeada: `C:` apuntando a `\\SRV01\Contabilidad`.
  - Dispositivos de almacenamiento extraíble (USB): Denegado acceso de lectura y escritura.

## 4. GPO_IT
- **Propósito**: Acceso administrativo completo.
- **Enlace**: UO `IT`
- **Configuraciones**:
  - Añadir `GS_IT` al grupo Administradores locales de los equipos.
  - Habilitar Escritorio Remoto (RDP).

## 5. GPO_Recepcion
- **Propósito**: Puesto público restringido.
- **Enlace**: UO `Recepcion`
- **Configuraciones**:
  - Panel de control y Configuración del PC deshabilitados.
  - Restricción de aplicaciones (AppLocker para solo permitir navegadores y ofimática).

## 6. GPO_RRHH
- **Propósito**: Acceso a expedientes.
- **Enlace**: UO `RRHH`
- **Configuraciones**:
  - Unidad de red mapeada: `H:` apuntando a `\\SRV01\RRHH`.

## 7. GPO_Direccion
- **Propósito**: Acceso completo, sin restricciones severas.
- **Enlace**: UO `Direccion`
- **Configuraciones**:
  - Permisos de administrador local.
