# V-4.57 - Fix PDIRECT/WEBSOCKET + acceso bots

- Corrige daño en archivos Python de redirección (`export LC_ALL`/`export TERM` dentro de `.py`).
- Agrega reparación de PDIRECT/WEBSOCKET y autostart systemd/fallback.
- Sanea `/etc/SSHPlus/PDirect.py`, `proxy.py`, `wsproxy.py` y copias `/bin` cuando corresponda.
- Agrega opción `[11] REPARAR PYDIRECT` dentro de PDIRECT/WEBSOCKET.
- Corrige wrappers `botssh` y `botwa` para abrir módulos reales Telegram/WhatsApp.
- Restaura helpers mínimos de UI/servicio faltantes en módulos Telegram/WhatsApp.
- No modifica lógica de usuarios, pagos, IA, backups ni configuraciones existentes.
