# N3N3-IA-PRO v6.75 — Mini Banner usuarios por GB en cada conexión

Cambio puntual solicitado:

- Corrige Mini Banner Custom HTTP Custom para usuarios creados por GIGAS.
- Causa encontrada: el antirepetición del Popup usaba un lock por usuario + IP + minuto; una reconexión SSH nueva podía quedar silenciada por el lock anterior.
- Para usuarios presentes en `/etc/SSHPlus/quota_gb.db`, el lock ahora identifica la conexión SSH real mediante el proceso `sshd`/`sshd-session`/`dropbear` (PID + starttime).
- Los hooks PAM account/session/MOTD de una misma conexión siguen deduplicados, pero una reconexión nueva recibe un nuevo ID y vuelve a mostrar el Mini Banner inmediatamente.
- Los usuarios SSH comunes conservan la lógica anterior sin cambios.
- Si el Mini Banner ya estaba activo al actualizar, el autoimpacto lo regenera automáticamente; no hace falta desactivarlo/activarlo de nuevo.

No se modificaron cuotas, consumo, tráfico real, usuarios, claves, puertos, BadVPN, CheckUser, bots, backups, clonación ni firewall.
