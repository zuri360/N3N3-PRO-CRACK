# V-1.83 N3N3-1A-PR0-CODE

## Fixes aplicados

### [01] GESTION USUARIOS → [04] USUARIOS ONLINE (sshmonitor)
- Detección robusta compatible con OpenSSH clásico Y OpenSSH 9.x (`sshd-session`).
- Método A: `ps -u usuario` buscando `sshd`, `sshd-session`, `dropbear`.
- Método B: `ps ax -o args=` buscando `sshd: usuario [priv]`, `sshd-session: usuario@pts`, `dropbear for usuario`.
- Fallback final: `who` si ningún método anterior devuelve sesión.
- Tiempo conectado calculado desde `/proc/PID/stat` + `btime` del kernel. Fallback a `who`.
- Tipo de conexión detectado: SSH, SSH/new, Dropbear, PY/WS.
- Ya no deja la tabla vacía cuando hay usuarios online.

### ONLINE: del menú principal y de GESTION USUARIOS
- Misma lógica robusta en `menu` y `gestion_usuarios`.
- Detecta `sshd-session` (OpenSSH 9.x) además del clásico `[priv]`.
- El contador ONLINE del menú y el de [04] ahora usan la misma base de detección.

### [04] SPEEDTEST (n3n3_speedtest)
- Método 2: si el repositorio packagecloud falla, descarga directamente el
  binario oficial Ookla desde `install.speedtest.net`.
- Compatible con x86_64, aarch64, armhf, i386.
