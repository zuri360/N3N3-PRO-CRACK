# V-4.27 - Backup completo SSH/TOKEN/HWID + separados

Base: V-4.26.

Cambios puntuales:

- Se aclaró dentro de [15] BACKUP Y RESTAURACION la opción:
  [01] Backup completo SSH/TOKEN/HWID -> /root/backup.vps

- La opción [01] genera un solo archivo compatible:
  /root/backup.vps

- Ese backup.vps incluye en un mismo archivo:
  - usuarios SSH comunes
  - usuarios TOKEN
  - usuarios HWID
  - /root/usuarios.db
  - /etc/SSHPlus/senha
  - /etc/SSHPlus/User-TOKEN
  - /etc/SSHPlus/User-HWID
  - /root/bloqueado
  - passwd/shadow/group/gshadow

- Se mantiene la opción separada:
  [12] TOKEN/HWID separado

- La opción [12] genera archivos independientes para no mezclar:
  - backup_token_FECHA.tar
  - backup_hwid_FECHA.tar

No se tocaron usuarios, licencias, BadVPN, CheckUser, bots, Manager, modo conexión ni menú principal.
