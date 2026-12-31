# V-1.84 N3N3-1A-PR0-CODE

## Fix aplicado

### [04] USUARIOS ONLINE - conteo doble corregido

**Problema:** Con OpenSSH 9.x cada conexión genera dos procesos simultáneos:
- `sshd-session: user@pts/0` → corre bajo el uid del usuario
- `sshd-session: user [priv]` → corre como root (proceso privilegiado paralelo)

El monitor encontraba ambos PIDs y contaba 2 por cada 1 conexión real.

**Solución:** La función `pids_for_user` ahora usa los métodos en cascada estricta:
- Método A: busca procesos bajo el uid del usuario → si encuentra algo, devuelve esos y para.
- Método B: solo activa si A no encontró nada (OpenSSH clásico donde todo corre como root).

Así un solo dispositivo conectado muestra `1/1` en lugar de `2/1`.
