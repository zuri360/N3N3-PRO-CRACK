# V5.49 - QA navegación completa bots Telegram/WhatsApp

- Se reforzó la navegación de BOT/S INTEGRACION, Telegram y WhatsApp.
- Se agregó protección contra EOF/read vacío en hubs y submenús para evitar bucles si la terminal corta entrada.
- Se probó con pexpect en contenedor la entrada/salida de hubs, métodos, menú interno y submenús principales.
- No se modificaron usuarios, tráfico, WebRemote, mini banner, pagos ni puertos.

## Validación realizada en contenedor
- Bash syntax OK: 177 scripts shell, 0 errores.
- Python real OK: 6 archivos, 0 errores.
- Python embebido Telegram OK.
- JavaScript embebido WhatsApp OK.
- Navegación revisada en código y rutas de retorno reforzadas con guardas `read || return`.
- Rutas comprobadas manualmente con pexpect: hub Telegram/WhatsApp, método payload, custom archivo y app hacia menú interno y retorno al hub.
- No se ejecutaron acciones destructivas reales como crear/borrar usuarios, instalar dependencias, levantar servicios o borrar sesiones.
