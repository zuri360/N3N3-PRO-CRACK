# Revisión de ventas, Mercado Pago y reventa — Bot WhatsApp v4.51

Revisión realizada sobre el runtime extraído de la base entregada N3N3 v7.09. Los cambios de este informe pertenecen al bot WhatsApp; no modifican los protocolos, los módulos del script ni las reglas de licencias.

## Errores confirmados y correcciones

| Área | Problema encontrado en el código | Corrección |
|---|---|---|
| Confirmación de ventas | El cron, el administrador y los tres perfiles podían confirmar la misma venta simultáneamente y crear cuentas o acreditar créditos repetidos. | Reserva atómica `PENDING/PENDING_MP → PROCESSING`, sobre SQLite compartido; confirmación posterior única. Una venta ya confirmada devuelve su estado sin volver a crear. |
| Reventa | Se comprobaba el saldo y se creaba la cuenta antes de descontar. Dos compras simultáneas podían superar el saldo. | Reserva de crédito y registro de operación en una sola transacción, antes del alta. |
| Fallo de alta | El estado comercial podía avanzar sin comprobar correctamente todos los pasos de la cuenta. | La venta no se confirma si falla el alta. Un resultado incompleto queda en `FULFILLMENT_REVIEW`, con identidad prevista y motivo. |
| Compensación de créditos | No existía una compensación comprobada para errores de creación. | Se devuelve una sola vez el crédito si el módulo de cuentas confirma que no quedó una cuenta creada. Una interrupción incierta conserva la reserva para revisión. |
| Mercado Pago | Bastaba encontrar un resultado con `status=approved`, sin cotejar importe, moneda, referencia o destinatario del cobro. | Se guarda el importe y la moneda de la compra, el `collector_id` de la preferencia y el identificador real del pago. Se cotejan y se consulta el detalle fresco del pago antes de entregar. |
| Perfiles | El mismo cron consultaba ventas de otros métodos con el token y la entrega del perfil actual. | Cada bot procesa sus ventas `whatsapp:perfil`; los registros históricos `whatsapp` corresponden al perfil Payload. |
| Pago repetido | No se almacenaba el identificador real de Mercado Pago para impedir reutilización. | `mp_payment_id` es único en el registro de metadatos de la venta. |
| Renovación de clientes | Se podía comprar renovación para un usuario ajeno y luego recibir su contraseña. | Se exige que la cuenta esté registrada bajo el teléfono del comprador, antes de iniciar el pago y al confirmar. |
| Permisos de reventa | Renovar, eliminar, listar y ver actividad no filtraban las cuentas por propietario. | Se comprueba el teléfono de la cuenta y la última asignación de reventa. Listados y actividad se limitan a cuentas propias. |
| Comprobantes | Un fallo de descarga podía terminar en “archivo recibido”. | Se exige una descarga real; se validan tipo y tamaño, y se conserva el archivo con permisos `600`. |
| Envío | Se podía informar “entregado” aunque WhatsApp no hubiese enviado el mensaje. | El aprovisionamiento y la entrega se registran por separado (`SENT`, `PENDING`, `QUEUED`); no se crea otra cuenta para resolver un envío fallido. |
| Consola del bot | Existía otra implementación de confirmación que podía tratar una compra de créditos como una cuenta SSH. | La consola llama al mismo runtime mediante `--approve-sale` / `--reject-sale`, sin abrir WhatsApp; las entregas se guardan en la cola del perfil. |

## Conservación y migración

- Se conservan las tablas y los registros existentes. Las nuevas tablas son `wa_sale_meta` y `wa_credit_events`.
- La migración espera a que termine SQLite antes de aceptar mensajes o iniciar tareas.
- Una transacción utiliza una conexión exclusiva, para no mezclar instrucciones de otras conversaciones. `BEGIN IMMEDIATE` protege la coordinación de los tres procesos.
- Las ventas antiguas que no guardaron moneda y `collector_id` permanecen disponibles para autorización manual. No se inventan estos datos tomando la configuración actual.
- Las credenciales de prueba `TEST-` no activan entregas automáticas reales. Se descartan pagos que indiquen expresamente `live_mode=false`; el campo opcional ausente no invalida por sí solo la respuesta documentada.
- Un proceso interrumpido después de crear la cuenta puede quedar en `PROCESSING` o `FULFILLMENT_REVIEW`. Se conserva ese estado para que el administrador verifique la cuenta antes de decidir; el cron no repite el alta.

## Pruebas realizadas

`node test_commerce.js`: **54 pruebas aprobadas** al cerrar esta revisión.

El conjunto ejecuta SQL real con `node:sqlite`, conexiones independientes y un adaptador de callbacks. Simula Linux, Mercado Pago y WhatsApp, sin crear cuentas reales, procesar pagos reales ni contactar clientes. Incluye carreras de aprobación/rechazo, acreditación y reserva de créditos, rollback por error SQL, autenticidad del pago, separación de perfiles, propiedad de cuentas, recepción fallida de archivos y escritura duradera de la cola.

Para correr este conjunto aislado hace falta Node 22.13 o superior por `node:sqlite`; el runtime productivo conserva el paquete `sqlite3` del bot y no depende de `node:sqlite`.

Estas pruebas comprueban la lógica y la persistencia. El acceso real a Mercado Pago, el estado de la sesión WhatsApp y el envío por la red dependen de las credenciales y de la conexión instalada en la VPS; no se validaron contra clientes reales.

## Referencias de la integración

Se contrastaron los campos y endpoints con la documentación oficial de [creación de preferencias](https://www.mercadopago.com.ar/developers/es/reference/online-payments/checkout-pro-preferences/create-preference/post), [búsqueda de pagos](https://www.mercadopago.com.ar/developers/es/reference/online-payments/checkout-pro-preferences/search-payments/get) y [detalle de un pago](https://www.mercadopago.com.ar/developers/es/reference/online-payments/checkout-pro-preferences/get-payment/get). La preferencia identifica al cobrador y el detalle del pago permite cotejar referencia, importe, moneda y estado antes de entregar.
