# V-5.13 - BANNER STATUS VERDE + AUTOSTART

- Ajuste solo de BANNER MJS / MINI BANNER CUSTOM PRO.
- El estado [18] BANNER MJS/CONEXION se pone verde si está activo el Banner MJS clásico o el Mini Banner Custom Pro.
- Al activar Banner MJS se marca autostart automáticamente.
- Al activar Mini Banner Custom Pro se marca autostart automáticamente.
- Si se reinicia la VPS, se intenta restaurar el banner activo mediante systemd y fallback @reboot cron.
- Se agregan menús de autostart: [05] AUTOSTART BANNER MJS y [11] AUTOSTART MINI.
- No se tocaron usuarios, tráfico, bots, backups, HWID/TOKEN, CheckUser, redirección, puertos ni firewall.
