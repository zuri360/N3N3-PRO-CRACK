# V-5.44 - Custom Archivo para Bots Telegram y WhatsApp

Cambios aplicados sobre V-5.44:

- Se agrega modo de entrega **Custom Archivo** sin eliminar los modos existentes.
- Modos disponibles:
  - Custom Payload: entrega Host + Payload.
  - Custom Archivo: entrega Host + archivo Custom preconfigurado/link + indicaciones editables.
  - App Personalizada: entrega app/link/archivo + indicaciones editables.
- Bot Telegram: nuevas variables `CUSTOM_FILE_URL`, `CUSTOM_FILE_PATH`, `CUSTOM_FILE_TEXT`.
- Bot WhatsApp: nuevas variables `WA_CUSTOM_FILE_LINK`, `WA_CUSTOM_FILE_PATH`, `WA_CUSTOM_FILE_INSTRUCTIONS`.
- No se modifica la lógica de usuarios, pagos, tráfico, puertos, WebRemote ni servicios.
