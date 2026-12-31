# V-5.20 - WEB REMOTE CONTROL TOTAL PRO + IMPACT FIX

- WEB REMOTE CONTROL pasa a WEB REMOTE CONTROL TOTAL PRO.
- Agrega pantalla login web propia con fondo profesional y nombre:
  Panel web By N3N3-IA-PRO.
- Al activar el panel desde el script muestra URL, usuario y clave.
- Agrega Control Total:
  - listar usuarios,
  - crear SSH,
  - crear usuario por gigas,
  - bloquear/desbloquear,
  - renovar,
  - cambiar límite,
  - cambiar clave,
  - eliminar,
  - estado VPS,
  - servicios,
  - puertos,
  - tráfico,
  - bots,
  - CheckUser,
  - actualizador,
  - Auto Fix WebSocket,
  - backup rápido.
- Mantiene Dominio / SSL HTTPS editable con Nginx + Certbot.
- Corrige impacto al primer intento: Install/list trae fallback embebido para web_remote_control y n3n3_ws_autofix si no llegan por raw/Manager.
- No se tocaron usuarios existentes, backups, HWID/TOKEN, CheckUser, tráfico, Mini Banner, redirección existente, UFW ni iptables.
