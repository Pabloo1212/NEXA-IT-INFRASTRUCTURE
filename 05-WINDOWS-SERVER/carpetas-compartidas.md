# Carpetas Compartidas

## Matriz de Permisos

| Ruta | Permisos de Recursos Compartidos (Share) | Permisos NTFS (Seguridad) |
|---|---|---|
| `\\SRV01\Compartido` | Todos: Lectura | Todos: Lectura/Ejecución |
| `\\SRV01\Marketing` | GS_Marketing, GS_IT: Cambio | GS_Marketing: Modificar, GS_IT: Control Total |
| `\\SRV01\Contabilidad` | GS_Contabilidad, GS_IT: Cambio | GS_Contabilidad: Modificar, GS_IT: Control Total |
| `\\SRV01\RRHH` | GS_RRHH, GS_IT: Cambio | GS_RRHH: Modificar, GS_IT: Control Total |
| `\\SRV01\Direccion` | GS_Direccion, GS_IT: Cambio | GS_Direccion: Modificar, GS_IT: Control Total |
| `\\SRV01\IT` | GS_IT: Control Total | GS_IT: Control Total |

## Permisos NTFS vs Share
- **Permisos de recurso compartido (Share)**: Se aplican solo cuando se accede a la carpeta a través de la red. Son la primera línea de defensa.
- **Permisos NTFS**: Se aplican a los archivos y carpetas a nivel de sistema de archivos, independientemente de si se accede por red o localmente.
- *Regla de oro*: El permiso efectivo siempre es el más restrictivo de la combinación entre permisos Share y NTFS.
