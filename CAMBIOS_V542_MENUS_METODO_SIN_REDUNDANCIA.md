# V5.42 - Menús por método sin redundancias

- Se revisaron los menús internos de cada método de entrega de Telegram y WhatsApp.
- Se mantuvo [01] TOKEN / ADMIN / CONFIG en cada método Telegram porque cada bot/método tiene configuración propia.
- Se mantuvo [01] QR / ADMIN / CONFIG en cada método WhatsApp porque cada bot/método tiene sesión/admin/configuración propia.
- Se renombraron opciones que podían parecer repetidas dentro del mismo método:
  - [12] GUIA / COMANDOS -> [12] COMANDOS TECNICOS
  - [16]/[17] VIDEO / GUIA CLIENTE -> INSTRUCTIVO CLIENTE
  - [14] VER QR / LOGS -> [14] QR ACTIVO / LOGS
- No se tocó lógica de usuarios, tráfico, pagos, puertos, WebRemote, mini banner ni creación SSH.
