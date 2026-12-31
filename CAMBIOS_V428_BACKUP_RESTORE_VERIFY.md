# V-4.28 - Verificación Backup / Restore

- Se verificó y reforzó la opción [15] BACKUP Y RESTAURACION.
- Backup completo SSH/TOKEN/HWID valida que /root/backup.vps exista, no quede vacío y sea TAR válido.
- Si existen User-TOKEN o User-HWID en la VPS, el backup verifica que entren dentro de backup.vps.
- Backups separados TOKEN/HWID ahora validan el TAR creado antes de reportar OK.
- Backup completo ZIP/TAR.GZ valida integridad antes de finalizar.
- Restaurar backup.vps ahora valida el archivo antes de extraer.
- Restaurar completo valida ZIP/TAR.GZ y backup.vps interno antes de restaurar.
- Si falla restauración, conserva respaldo previo para recuperación.

Solo se tocó Modulos/userbackup y archivos de versión.
