# V-1.63 N3N3-1A-PR0-CODE

## Fix: [01] GESTION DE USUARIOS > [12] TRAFICO POR USUARIO

Antes el módulo mostraba consumo global de la máquina pero dejaba el consumo
por usuario en cero (todo caía en SISTEMA). Se reparó SOLO este módulo
(Modulos/trafico_usuarios), sin tocar el resto del script.

### Causa
La atribución por usuario fallaba al resolver el dueño de cada conexión:
- No contemplaba `sshd-session:` de OpenSSH 9.x (solo `sshd:`).
- Dependía de `who`, que no lista a los usuarios tunelados sin PTY (los típicos
  clientes de SSH/SSL/Inyector), por lo que sus IPs no entraban en las reglas.
- El chequeo de puertos de servicio se recalculaba por cada conexión, haciendo
  el escaneo lento.

### Cambios
- Resolución de usuario robusta y multi-señal, en este orden:
  1. uid del socket reportado por `ss -e` (uid:NNNN >= 1000).
  2. loginuid asignado por PAM (`/proc/PID/loginuid`), confiable incluso para
     túneles sin PTY.
  3. args del proceso, ahora soporta `sshd:`, `sshd-session:` y dropbear.
  4. recorrido de procesos hijos.
  5. owner del proceso.
  6. IP remota vía `who` (para usuarios con PTY).
- `conn_snapshot` captura `uid:` del socket además de pid/inode/bytes.
- `active_user_ips` ahora extrae pares usuario/IP reales desde las conexiones
  `ss` activas, de modo que las reglas de UDP/BadVPN y el fallback TCP por IP
  también cubren a los usuarios tunelados que no aparecen en `who`.
- `is_service_port` cachea los puertos de servicio por escaneo (más rápido,
  evita que el escaneo parezca colgado).

### Sin cambios
- Mismo formato de base de datos (trafico_usuarios.db).
- Mismo menú [1..8], reporte, exportación CSV y reinicio del contador.
- Misma lógica de cierre del total: USUARIOS + SISTEMA = RED GLOBAL DOWN/UP.
- No se modificó ningún otro módulo ni el menú principal.
