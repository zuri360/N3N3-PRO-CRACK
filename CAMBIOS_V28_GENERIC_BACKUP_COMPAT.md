# V-2.8 - Compatibilidad genérica de backups de usuarios

Cambios aplicados solamente en `Modulos/userbackup` y archivos de versión.

## Nuevo

- Se agregó la opción `[8] Hacer compatible cualquier backup de usuarios`.
- Permite convertir backups externos al formato `backup.vps` compatible con N3N3-IA-PRO.
- Detecta usuarios comunes con usuario + clave.
- Detecta cuentas TOKEN cuando el backup trae token o archivos relacionados.
- Detecta cuentas HWID cuando el backup trae HWID o archivos relacionados.
- Acepta archivos de texto, `.vps`, `.tar`, `.tar.gz` y `.zip`.
- Genera `/root/backup.vps` y guarda copia en `/root/SSHPLUS_BACKUPS/`.

## No tocado

- No se modificó la lógica de creación de usuarios.
- No se modificó la validación de licencia.
- No se modificó la actualización GitHub.
- No se modificó el menú principal ni otros módulos.
