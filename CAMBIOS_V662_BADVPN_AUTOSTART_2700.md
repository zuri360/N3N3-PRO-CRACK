# N3N3-IA-PRO v6.62 - BadVPN Auto-start + puerto 2700

Cambio puntual solicitado sobre BadVPN UDPGW.

- El puerto predeterminado para nuevas activaciones pasa a **2700**.
- `[01] ACTIVAR BADVPN 2700 + AUTOSTART` crea/repara la unidad systemd, la habilita para el arranque y la inicia.
- `[02] AGREGAR OTRO PUERTO + AUTOSTART` permite sumar puertos sin cerrar los anteriores y deja cada unidad extra habilitada al reiniciar la VPS.
- El estado muestra explícitamente si el **Auto-start principal** está ACTIVADO/DESACTIVADO y el estado de los puertos extra.
- Detener/deshabilitar continúa apagando y deshabilitando BadVPN como antes.
- No se modificaron usuarios, HWID/TOKEN, tráfico, backups, banners, CheckUser, bots ni otros servicios.

Compatibilidad: configuraciones existentes se conservan. El 2700 es el puerto automático al usar la opción de activación; los puertos adicionales siguen pudiéndose agregar manualmente.
