# CAMBIOS V-4.23 - TOKEN / HWID eliminación e interfaz

Base: N3N3-1A-PR0 V-4.22.

Archivos tocados:
- Modulos/usuarios_token_hwid
- archivos de versión

Cambios:
- Mejorada la interfaz interna de USUARIOS TOKEN / HWID.
- Mejorada la creación de cuentas TOKEN.
- Mejorada la creación de cuentas HWID.
- Corregida la eliminación de TOKEN/HWID cuando userdel no logra borrar el usuario.
- La eliminación ahora limpia también:
  - /etc/passwd
  - /etc/shadow
  - /etc/group
  - /etc/gshadow
  - /root/usuarios.db
  - /etc/SSHPlus/User-TOKEN
  - /etc/SSHPlus/User-HWID
  - /etc/SSHPlus/senha/usuario
  - /root/bloqueado
- Antes de eliminar guarda un respaldo en /root/SSHPLUS_BACKUPS/token_hwid/.
- Listado más profesional con tipo, alias, límite, vencimiento y estado.

No se tocó:
- usuarios comunes
- licencias
- backups
- BadVPN
- CheckUser
- Manager
- actualización
- menú principal
