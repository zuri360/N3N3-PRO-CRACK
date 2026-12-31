# N3N3-IA-PRO v7.15 · Bot WhatsApp v4.52

Base: N3N3 v7.14. Fecha: 17/09/2026.

## Causa y corrección

La configuración del módulo usaba `pesos` como valor predeterminado de moneda.
Al registrar una compra, el bot exigía tres letras y respondía `Moneda inválida`
antes de llamar a Mercado Pago. El mismo registro de venta bloqueaba también
las transferencias, renovaciones y compras de créditos.

- El runtime reconoce el valor argentino anterior `pesos` y sus variantes
  `peso`, `peso argentino`, `pesos argentinos` y `AR$`, usando `ARS` en la venta.
- Se conservan los importes y los códigos explícitos de otras monedas. No se
  realiza conversión de precios ni se cambia la moneda de ventas anteriores.
- Las configuraciones nuevas usan `ARS`; al guardar desde el menú, la moneda
  se normaliza en JSON y en el archivo de configuración del perfil.
- Una moneda con formato desconocido se informa antes de guardar o crear la
  venta, indicando dónde debe revisarla el administrador.
- El informe de impacto incluye la comprobación de esta reparación y muestra
  el runtime WhatsApp v4.52. Las copias y los hashes de actualización coinciden.

La referencia oficial de preferencias de Mercado Pago documenta `currency_id`
y muestra `ARS` en sus ejemplos de Argentina:
https://www.mercadopago.com.ar/developers/es/reference/online-payments/checkout-pro-preferences/create-preference/post

## Aplicación

Actualizar Manager a v3.60 y luego N3N3 a v7.15 en la VPS que ejecuta WhatsApp.
El refresco incorpora el código a las instancias instaladas, conservando sus
precios, token, configuración y sesión. Reinicia únicamente los servicios que
ya estaban activos; un bot detenido recibe el código y permanece detenido.
Si el perfil usa una ejecución externa que no puede reiniciarse de forma
segura, el informe indica el componente pendiente para revisión.

En un bot instalado debe aparecer `[OK] Runtime WhatsApp v4.52`. Después,
escribir `comprar` para iniciar una compra nueva. Un perfil sin instalar sigue
figurando como `[SIN INSTALAR]` y usa el código corregido al instalarlo.

## Verificación y límites

La prueba de la secuencia de la captura falla en la v7.14 con el mensaje exacto
`Moneda inválida` y genera el enlace con el código corregido.

Se prueban compras de 7/15/30 días, perfiles, transferencia, links manuales,
renovaciones, créditos, fallos de la API y la entrega una sola vez. Se conserva
la comprobación de importe, moneda, vendedor, referencia y estado aprobado
antes de entregar, incluyendo la consulta del detalle del pago.

Las pruebas usan SQLite real temporal, Mercado Pago/WhatsApp simulados y
operaciones de cuentas simuladas. No se utilizó un token real, no se realizó
un cobro y no se comprobó el pago desde la VPS del usuario.

Se conservan los arreglos anteriores de HWID, Rufus, actualización e inicio de
sesión. El Manager mantiene la validación de integridad incorporada en v3.59.
