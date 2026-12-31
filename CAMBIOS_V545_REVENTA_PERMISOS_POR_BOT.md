# V5.45 - Reventa con permisos por bot/método

Base: V5.44.

## Telegram
- Reventa ahora acepta autorización por ID + @username.
- Cada revendedor puede tener métodos autorizados: payload, custom_file, app o all.
- Cada método mantiene su propia config/token/servicio/logs, pero ventas/precios/revendedores siguen compartidos.
- Si el revendedor no está autorizado para ese método, el bot no le abre el panel de reventa.
- Compatible con formato viejo ID:nombre:permisos.

## WhatsApp
- Reventa ahora acepta reglas por número + alias.
- Cada revendedor puede tener métodos autorizados: payload, custom_file, app o all.
- Compatible con lista vieja WA_RESELLERS + WA_RESELLER_PERMS.
- Si el revendedor no está autorizado para ese método, se informa y no se habilita la reventa.

## No tocado
- Usuarios SSH.
- Tráfico.
- Mini banner.
- WebRemote.
- Puertos.
- Pagos existentes.
- Lógica general de creación.
