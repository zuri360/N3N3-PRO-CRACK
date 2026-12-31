# V-1.37 N3N3-1A-PR0-CODE

## Tráfico por usuario corregido

- Se eliminó el reparto igualitario del tráfico global entre usuarios.
- El módulo `trafico_usuarios` ahora intenta medir tráfico real por conexión SSH/Dropbear usando `ss -tnpi` y los contadores TCP `bytes_acked` / `bytes_received`.
- El tráfico que no puede atribuirse a un usuario queda separado como `SISTEMA`, para que la suma de usuarios + sistema cierre con el contador global `RED DOWN/UP`.
- Al detectar datos viejos del método anterior, hace backup y reinicia la base de tráfico por usuario para no conservar consumos falsos.
- Se recomienda escaneo automático cada 1 a 5 minutos para mayor precisión.
