# N3N3 v7.16 · WhatsApp v4.53 · APP personalizada

Base: N3N3 v7.15. Conserva la corrección de Mercado Pago para la moneda `pesos`/ARS, el arreglo de HWID/Exp del Bot Admin, Rufus y las mejoras de actualización anteriores.

## Configuración

1. Actualizá Manager a v3.61 y luego N3N3 a v7.16 en la VPS del bot.
2. Entrá al bot WhatsApp de **APP PERSONALIZADA → [10] CONFIG ENTREGA → [18] TIPO DE CUENTA**.
3. Elegí **[01] Usuario y clave**, **[02] TOKEN** o **[03] HWID**. Usuario y clave sigue como valor predeterminado.
4. En **[10] APP PERSONALIZADA**, cargá un enlace de descarga HTTP/HTTPS o un APK local válido. También podés administrar el APK desde **[13] GESTIONAR APK** del menú principal del bot.
5. En **[17] INSTRUCTIVO CLIENTE**, editá las instrucciones y el video opcional. Para TOKEN/HWID, `{tipo}` se reemplaza por el método elegido. La guía de usuario/clave se conserva por separado.
6. Para TOKEN, la app debe ser compatible con la clave madre que ya configuraste en el módulo TOKEN/HWID de N3N3. El bot reutiliza esa configuración; no necesita que el cliente conozca la clave. Si la clave madre está desactivada, conserva el modo propio del módulo: token como usuario y clave.

La configuración se lee nuevamente al recibir cada mensaje. Si el bot ya estaba instalado, la actualización reemplaza su runtime y reinicia los servicios que estaban activos. Un bot sin instalar sigue requiriendo **[02] INSTALAR / ACTIVAR BOT** y su vinculación inicial.

## Compra y activación

- El cliente elige su plan y paga con Mercado Pago. El bot comprueba la aprobación, importe, moneda, cuenta cobradora y referencia de la venta antes de continuar.
- En transferencias o enlaces manuales, el administrador confirma el pago como antes.
- Al aprobarse, la venta queda pagada y esperando identificador. El bot envía el enlace o APK, la guía de instalación y solicita el TOKEN/HWID de la app.
- El cliente pega el identificador completo. Se admiten también `TOKEN: identificador` y `HWID: identificador`.
- El bot crea la cuenta con el módulo local de N3N3 y comprueba tipo, límite, estado y vencimiento antes de enviar **Activación completada**.
- TOKEN admite 3–64 caracteres; HWID clásico y largo se detectan automáticamente, con 3–128 caracteres. Los identificadores admiten letras ASCII, números, punto, guion y guion bajo; empiezan con letra o número.
- La cuenta usa los días y conexiones del plan comprado. La contraseña de TOKEN no se envía al cliente ni se guarda en el historial de ventas de WhatsApp.

## Continuidad y renovaciones

La venta guarda el tipo de cuenta y los datos de instalación al generarse el pago. Cambiar la configuración después no altera una compra pendiente ni convierte una compra SSH anterior.

Si el bot se reinicia mientras espera el identificador, el cliente puede escribir `menu`, `activar` o pegarlo directamente. No debe volver a pagar. Un identificador inválido o ajeno mantiene la compra pagada para poder corregirlo. No se reemplazan cuentas de otros clientes.

`Renovar` acepta usuario, TOKEN o HWID. Las cuentas de app registradas por el mismo bot y comprador se renuevan conservando su tipo, aunque haya cambiado el selector; el plan nuevo actualiza sus días y conexiones. Un nuevo pago seguido del mismo identificador propio también renueva esa cuenta sin duplicarla.

En **[08] CLIENTES / VENTAS → [06] ACTIVACIONES PAGADAS**, los estados indican:

- `ID?`: pago aprobado, esperando identificador.
- `ACT`: activación en proceso.
- `REV`: pago aprobado; el administrador debe revisar la activación.

Si el sistema interrumpe una operación de cuentas o la comprobación final falla, conserva el pago y requiere revisión. No repite automáticamente una operación ambigua ni informa una activación exitosa. Los vencimientos y la administración de cuentas TOKEN/HWID siguen usando el módulo de N3N3.

## Validación

128 pruebas aisladas aprobadas: pagos y estados reales en SQLite, WhatsApp/Mercado Pago simulados, funciones locales TOKEN/HWID con archivos temporales y comandos NSS/cuentas simulados, configuración, actualización del runtime y reporte de impacto. Incluye identificación inválida, cuentas ajenas, renovaciones, reinicio y mensajes concurrentes.

No se realizaron pagos, se enviaron mensajes externos ni se crearon cuentas en una VPS real. La conexión desde tu app personalizada requiere comprobarse en tu VPS con su configuración y un pago de prueba controlado.
