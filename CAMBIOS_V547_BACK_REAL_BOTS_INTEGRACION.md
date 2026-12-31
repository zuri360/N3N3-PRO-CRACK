# V5.47 - Back real desde bots integración

- Corrige navegación real al entrar desde BOT/S INTEGRACION.
- Al entrar en BOT TELEGRAM SSH y elegir un método, [00] VOLVER retorna al selector de métodos Telegram.
- Al estar en el selector de métodos Telegram, [00] VOLVER retorna a BOT/S INTEGRACION.
- Lo mismo aplicado para BOT WHATSAPP SSH.
- Los módulos de bot ya no llaman al menú principal del script desde [00] VOLVER.
- Los wrappers botssh/botwa fuerzan entrada al HUB de métodos y evitan saltar directo al menú principal.
- No se tocaron usuarios, tráfico, pagos, puertos, mini banner ni WebRemote.
