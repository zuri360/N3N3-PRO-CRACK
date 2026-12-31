# V-4.32 - Backup usuarios por GB + Selector PRO

- Se agregó backup individual de usuarios por GIGAS (`/root/backup_gigas.vps` y copia fechada en `/root/SSHPLUS_BACKUPS/gigas/`).
- El backup completo `/root/backup.vps` ahora incluye SSH común + usuarios por GB + TOKEN + HWID.
- La restauración completa también restaura `quota_gb.db` y `trafico_usuarios.db` cuando vienen en el backup.
- Se agregó restauración individual de usuarios por GB con fusión segura sobre la base actual.
- Los usuarios por GB ya no se mezclan dentro del backup/restauración de SSH común.
- Se mejoró el selector de backups con estética N3N3-IA-PRO: muestra nombre, tamaño, fecha, ruta y selección por número.
- Se mantienen las opciones CONVERTIR / REPARAR.
