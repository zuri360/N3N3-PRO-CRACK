# V-4.44 - Bot Telegram: confirmación simple y listado de clientes/ventas

- Confirmación simplificada de ventas pendientes.
- Permite autorizar con S si hay una única venta pendiente.
- Permite confirmar/rechazar pegando número de lista [01] o ID completo.
- Nuevo menú [14] CLIENTES / VENTAS dentro del Bot Telegram.
- Lista todas las ventas, pendientes, confirmadas/vendidas y rechazadas.
- Muestra cliente, usuario, días, precio, método, fecha de creación y vencimiento.
- Mejora el envío de credenciales a Telegram separando host y payload.
- Si Telegram devuelve HTTP 400, intenta fallback sin HTML y muestra advertencia real.
- No toca IA, backups, usuarios, conexiones ni Mercado Pago funcional.
