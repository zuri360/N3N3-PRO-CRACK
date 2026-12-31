# V-4.39 — Bot Telegram Ventas / Reventa PRO

Cambios aplicados solo sobre el módulo `n3n3_telegram_ssh_bot`:

- Se reemplazó el bot básico por un flujo profesional de ventas y reventas.
- Menú de ventas con propaganda editable, nombre del cliente, planes editables y compra guiada.
- Planes por defecto:
  - 30 días / 2 conexiones / $10.000
  - 15 días / 2 conexiones / $7.000
  - 7 días / 2 conexiones / $3.000
- Pago por transferencia con alias/CBU/CVU editable y comprobante por bot.
- Mercado Pago opcional mediante Access Token para generar enlaces de pago.
- Ventas pendientes con confirmación desde la VPS o desde Telegram admin.
- Al confirmar una venta se crea el usuario Linux SSH y el cliente recibe usuario, clave, días, conexiones, host custom y payload.
- Host funcional y payload editables desde el panel.
- Menú de reventa separado con revendedores autorizados por ID numérico Telegram.
- Permisos editables por revendedor: create, renew, delete, online, list, gb, token, hwid, block, all.
- Reventa permite crear usuarios SSH común, por GB, TOKEN y HWID desde Telegram según permisos.
- El dueño recibe alerta por cada venta o acción del revendedor.
- La VPS puede listar ventas pendientes y ventas de reventa.
- Se agregó guía clara para Token, ID numérico administrador y comandos.
- Se conserva compatibilidad con comandos admin anteriores: /crear, /del, /renovar, /limite, /online.
- Se mantienen systemd, modo directo de respaldo, logs y reparación del bot.
