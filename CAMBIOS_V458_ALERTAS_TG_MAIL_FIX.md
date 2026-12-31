# V-4.58 - Fix alertas Telegram/Mail

- Corrige write_conf_file faltante en Bot Telegram.
- Las alertas Telegram ya no usan el chat del cliente por defecto: se envían solo al CHAT ID/@ TG configurado.
- El bot recarga configuración de alertas desde /etc/N3N3/telegram_bot.env sin necesidad de reiniciar para cambios de destino.
- Reorganiza correo de alertas en una opción única de cuenta de envío: Gmail, Outlook, SMTP personalizado o correo local VPS.
- Mantiene cola de alertas WhatsApp para que el bot WhatsApp activo las entregue al número configurado.
