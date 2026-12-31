# V-4.7 - Reparación de base actual de usuarios

Cambios puntuales:

- Se agregó una opción nueva dentro de `[15] BACKUP Y RESTAURACION`:
  - `[10] Reparar base actual de usuarios`
- La opción crea respaldo previo antes de tocar archivos.
- Revisa y repara:
  - `/etc/passwd`
  - `/etc/shadow`
  - `/etc/group`
  - `/etc/gshadow`
  - `/root/usuarios.db`
  - `/etc/SSHPlus/senha`
- Limpia usuarios inválidos, duplicados, líneas rotas, huérfanos y caracteres que puedan romper la base.
- Reconstruye límites faltantes en `usuarios.db`.
- Repara archivos de contraseñas visibles dañados o faltantes.
- Genera reporte en `/root/SSHPLUS_BACKUPS/reporte_reparacion_usuarios_FECHA.txt`.

No se tocaron menús principales, licencias, Manager, conexiones, BadVPN, herramientas, tráfico ni actualización GitHub.
