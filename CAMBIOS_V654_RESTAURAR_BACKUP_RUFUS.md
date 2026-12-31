# v6.54 — Restaurar backup Rufus (.admrufu JSON)

Cambio único de esta versión:

- Agregada la opción **[21] Restaurar backup Rufus** en `Modulos/userbackup`.
- Lee el formato JSON usado por ADMRufu: objeto `ssh`, contraseña `pass`, vencimiento `expira` y límite `conecciones`.
- Detecta automáticamente archivos `.admrufu` o permite pegar una ruta manual.
- Muestra una vista previa sin exponer contraseñas.
- Conserva la fecha comercial exacta y el límite de conexiones.
- Convierte los usuarios a la estructura N3N3: cuenta Linux, `/root/usuarios.db` y `/etc/SSHPlus/senha/<usuario>`.
- Crea un respaldo previo antes de modificar cuentas.
- No borra usuarios; los existentes se omiten por defecto y sólo se actualizan si el administrador lo elige.
- Protege cuentas del sistema y omite registros vencidos o inválidos.
- El importador Multi-Script también reconoce ahora ADMRufu JSON además del formato heredado.

No se modificaron menús, bots, CheckUser, límites, tráfico, instalaciones ni otras funciones fuera del sistema de backup/importación.
