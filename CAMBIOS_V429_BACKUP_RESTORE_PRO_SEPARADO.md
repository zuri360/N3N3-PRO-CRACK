# V-4.29 - Backup / Restauración profesional SSH, TOKEN y HWID

Cambios aplicados solo en `Modulos/userbackup`:

- Menú de backup reordenado sin opciones repetidas.
- Nueva opción: Backup usuarios SSH común.
- Nueva opción: Backup completo SSH/TOKEN/HWID en `/root/backup.vps`.
- Nueva opción: Backup TOKEN/HWID individual.
- Nueva opción: Restaurar usuarios SSH común.
- Nueva opción: Restaurar completo `backup.vps`.
- Nueva opción: Restaurar TOKEN.
- Nueva opción: Restaurar HWID.
- Se mantiene restauración completa ZIP/TAR.GZ.
- Se mantienen conversión Chumo, compatibilizar backup, convertir AGN, reparar base y ver carpeta.

Seguridad de restauración:

- Los backups individuales se restauran fusionando con la base actual.
- Restaurar SSH común no pisa TOKEN/HWID.
- Restaurar TOKEN no pisa SSH común ni HWID.
- Restaurar HWID no pisa SSH común ni TOKEN.
- Antes de restaurar se crea respaldo previo automático.
