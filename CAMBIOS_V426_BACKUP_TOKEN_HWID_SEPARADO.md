# V-4.26 - Backup separado TOKEN / HWID

Cambios aplicados solamente en `Modulos/userbackup`:

- El backup compatible `/root/backup.vps` ahora incluye también:
  - `/etc/SSHPlus/User-TOKEN`
  - `/etc/SSHPlus/User-HWID`
  - `/root/bloqueado`
- Al crear backup compatible, también se generan backups separados para no mezclar cuentas:
  - `/root/SSHPLUS_BACKUPS/token_hwid/backup_token_FECHA.tar`
  - `/root/SSHPLUS_BACKUPS/token_hwid/backup_hwid_FECHA.tar`
- Cada backup separado incluye:
  - archivo TOKEN/HWID correspondiente
  - claves visibles de `/etc/SSHPlus/senha/`
  - registros filtrados de `/root/usuarios.db`
  - entradas filtradas de passwd/shadow/group/gshadow
  - reporte de usuarios detectados
- Se agregó opción `[12] Backup TOKEN/HWID` dentro de Backup y Restauración.

No se tocaron usuarios, licencias, BadVPN, CheckUser, bots, Manager, menú principal ni conexiones.
