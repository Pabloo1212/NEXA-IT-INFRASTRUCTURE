# Usuarios y Grupos

## Convención de Nombres
- **Formato**: `nombre.apellido`
- **Contraseña inicial**: `Nexa2024!` (Debe cambiarse en el primer inicio de sesión).

## Grupos de Seguridad
Se han creado grupos globales para la administración de permisos:
- `GS_Direccion`, `GS_Recepcion`, `GS_Marketing`, `GS_Contabilidad`, `GS_IT`, `GS_RRHH`
- `GG_Todos` (Todos los empleados)
- `GG_Administradores` (Personal de IT)

## Listado de Empleados

| Nombre | Usuario | UO | Grupos |
|---|---|---|---|
| Carlos Mendoza | carlos.mendoza | Direccion | GS_Direccion |
| Ana Ruiz | ana.ruiz | Recepcion | GS_Recepcion |
| Laura Sánchez | laura.sanchez | Marketing | GS_Marketing |
| Pablo Torres | pablo.torres | Marketing | GS_Marketing |
| Sofía Navarro | sofia.navarro | Marketing | GS_Marketing |
| Miguel Herrera | miguel.herrera | Contabilidad | GS_Contabilidad |
| Elena Moreno | elena.moreno | Contabilidad | GS_Contabilidad |
| David López | david.lopez | IT | GS_IT, GG_Administradores |
| Alejandro Ruiz | alejandro.ruiz | IT | GS_IT, GG_Administradores |
| Carmen Iglesias | carmen.iglesias | RRHH | GS_RRHH |

## Script de PowerShell
```powershell
# Ejemplo de creación de usuario
New-ADUser -Name "Carlos Mendoza" -GivenName "Carlos" -Surname "Mendoza" `
  -SamAccountName "carlos.mendoza" -UserPrincipalName "carlos.mendoza@nexa.local" `
  -Path "OU=Direccion,OU=NEXA,DC=nexa,DC=local" `
  -AccountPassword (ConvertTo-SecureString "Nexa2024!" -AsPlainText -Force) `
  -Enabled $true -ChangePasswordAtLogon $true
```
