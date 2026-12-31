# V-4.30 - Restauración SSH común compatible

- Se corrigió la restauración de usuarios SSH comunes desde backups antiguos `backup.vps`.
- La opción Restaurar usuarios SSH común ahora acepta:
  - backup separado `backup_ssh_comun.vps` / `backup_ssh_comun_*.tar`
  - backup clásico `/root/backup.vps` con `etc/passwd`, `etc/shadow`, `root/usuarios.db` y `etc/SSHPlus/senha`.
- Si el backup clásico trae TOKEN/HWID, la restauración SSH común los excluye para no mezclarlos.
- Restauración TOKEN y Restauración HWID también pueden adaptarse desde backup clásico si trae `User-TOKEN` o `User-HWID`.
- Se mantiene la restauración completa para recuperar SSH/TOKEN/HWID todo junto.
- No se tocaron usuarios, licencias, BadVPN, CheckUser, bots, Manager ni menú principal.
