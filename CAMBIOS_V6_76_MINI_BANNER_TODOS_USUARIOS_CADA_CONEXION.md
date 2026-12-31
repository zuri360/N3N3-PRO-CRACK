# N3N3-IA-PRO v6.76 — Mini Banner en cada conexión para todos los usuarios

Cambio puntual solicitado:

- Mantiene el fix v6.75 que ya funcionaba para usuarios por GIGAS.
- Extiende la misma deduplicación por conexión SSH real a TODOS los tipos de usuario:
  - [01] Usuario SSH común.
  - [02] Test SSH.
  - [03] TOKEN / HWID.
  - [04] Usuarios por GIGAS.
- El Mini Banner se muestra una vez por conexión SSH real y vuelve a mostrarse después de desconectar/reconectar, aunque la reconexión ocurra dentro del mismo minuto.
- Los hooks PAM account/session/MOTD de una misma conexión se deduplican mediante PID + starttime del proceso sshd/sshd-session/dropbear.
- El viejo lock usuario+IP+minuto deja de usarse para todos los usuarios.
- Si el Mini Banner ya estaba activo al actualizar, el autoimpacto lo regenera automáticamente.

No se modificaron creación de usuarios, cuotas GB, tráfico, claves, TOKEN/HWID, BadVPN, backups, clonación, puertos, bots, CheckUser ni firewall.
