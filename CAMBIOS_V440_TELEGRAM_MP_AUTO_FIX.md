# V-4.40 — Bot Telegram Mercado Pago automático / links editables

- Solo se modificó el módulo del Bot Telegram SSH.
- Mercado Pago API ahora genera link único por venta con referencia interna.
- El bot verifica pagos aprobados automáticamente y, al aprobarse, crea usuario SSH y entrega usuario, clave, host custom y payload.
- Se mantiene modo de links editables por plan para confirmación manual.
- Se agregó submenú Mercado Pago: Access Token, modo auto/api/links, links por plan, intervalo de verificación y prueba API.
- Ventas pendientes ahora permite verificar Mercado Pago manualmente desde la VPS.
- No se tocaron IA, backups, usuarios, conexiones ni menú principal.
