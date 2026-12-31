# V-5.21 - WEB REMOTE UI / MENU N3N3 FIX

- Corrige Control Total Web:
  - cada botón abre su función correcta,
  - salida limpia sin códigos ANSI,
  - puertos en tabla,
  - online/tráfico/servicios con vista web prolija.
- Corrige Menú N3N3 en Web:
  - ya no manda todas las opciones a Estado VPS,
  - cada card apunta a su acción real,
  - cards con descripción y botón correcto.
- Mantiene login propio "Panel web By N3N3-IA-PRO".
- Mantiene control usuarios SSH/GB, bloquear, renovar, clave, límite y eliminar.
- Refuerza impacto al primer intento con fallback embebido V5.21 para web_remote_control y n3n3_ws_autofix.
- No se tocaron usuarios existentes, backups, HWID/TOKEN, CheckUser, tráfico, Mini Banner, redirección existente, UFW ni iptables.
