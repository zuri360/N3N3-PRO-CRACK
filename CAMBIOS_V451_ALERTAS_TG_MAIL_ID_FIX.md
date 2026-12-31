# V-4.51 - Alertas Telegram/WhatsApp/Mail + identificación automática cliente

- Bot Telegram: identificación automática de cliente por @username, nombre e ID Telegram.
- Compra guiada: ya no pide nombre si el cliente se puede identificar automáticamente.
- Alertas: prueba real de alertas desde VPS.
- Alertas Telegram: resuelve @usuario si ese usuario ya habló con el bot; recomienda ID numérico para chat privado.
- Alertas Mail: agregado SMTP configurable y fallback local sendmail/mail.
- Alertas WhatsApp: mantiene cola a `/var/lib/n3n3-alerts/whatsapp_alerts.jsonl` para que el bot WhatsApp activo la procese.
- Soporte/Ayuda: refuerzo para avisar al dueño por los canales configurados.
- Logs Telegram: agrega guía rápida para HTTP 401, HTTP 400, red y versión vieja en memoria.
- No se tocaron usuarios, backups, conexiones, IA avanzada ni flujos fuera del módulo de alertas/Telegram.
