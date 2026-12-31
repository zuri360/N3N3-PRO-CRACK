# V-4.45 - Bot Telegram alertas, vencimientos y renovación guiada

- Alerta del menú principal ahora identifica el origen: TG / WA.
- Bot Telegram: agrega menú [15] Alertas / Vencimientos.
- Alertas configurables por Telegram, WhatsApp y mail.
- Mensajes de alerta incluyen precio de venta, total acumulado vendido y frase motivadora aleatoria.
- Ventas pendientes y confirmadas disparan alertas al dueño.
- WhatsApp bot consume cola de alertas externa desde /var/lib/n3n3-alerts/whatsapp_alerts.jsonl cuando está activo.
- Cliente de Telegram queda registrado con ID/@username para identificar ventas y vencimientos.
- Usuario Linux generado usa preferentemente el @username de Telegram o el alias del cliente.
- Agrega aviso automático de próximo vencimiento al cliente con botón de renovación.
- Renovación guiada: cliente elige plan, envía comprobante o paga MP; al confirmar se renueva el mismo usuario.
- Conexiones por defecto para planes nuevos: 1, editable desde configuración de ventas.
- No modifica lógica de IA, backup, conexiones ni usuarios fuera del bot.
