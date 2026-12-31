# N3N3-IA-PRO v6.56

Correcciones puntuales sobre v6.55:

- MEGA con 2FA: corrige la escritura del campo `2fa`, detecta versiones antiguas de rclone y actualiza desde el instalador oficial cuando es necesario. La sesión y la clave maestra quedan persistidas para el cron.
- Configuración de correo: permite reutilizar SMTP de Telegram/WhatsApp/WebRemote o configurar Gmail, Outlook y SMTP personalizado directamente desde Copias automáticas.
- Clonado VPS: la opción de descarga inicia un servidor HTTP temporal independiente de Apache/Nginx, genera una ruta aleatoria, abre UFW si está activo y elimina el enlace automáticamente.
- Se agregó la opción `[07] Cerrar link temporal`.

No se modificaron usuarios, CheckUser, bots, puertos ni la lógica de ventas.
