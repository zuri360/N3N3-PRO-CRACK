# N3N3-IA-PRO v7.18 · Listas de usuarios

Esta entrega continúa N3N3 v7.17 y corrige la lista general y la lista propia de TOKEN/HWID. Es un paquete completo.

## Presentación

- Cada cuenta tiene un número, tipo y alias destacados, con separación entre cuentas.
- Las cuentas TOKEN/HWID muestran su código completo en una línea propia. Los códigos largos continúan en las líneas necesarias, sin puntos suspensivos ni recortes.
- La lista general conserva las cuentas SSH y muestra sus credenciales cuando puede verificar su tipo. Las cuentas TOKEN/HWID no muestran la contraseña interna de la app.
- Ambas listas usan el mismo cálculo de fecha y días restantes. La vigencia se muestra separada de HABILITADO/BLOQUEADO; una cuenta vencida ya no figura simplemente como ACTIVO.
- El recuadro azul/celeste se adapta al ancho de la terminal. Respeta la marca de revendedor y los modos compactos fijados en la configuración.
- La lista general conserva el resumen de cuentas, conexiones aproximadas, valor acumulado y registros V2Ray.

## Privacidad y selección de cuentas

El nuevo módulo `Modulos/n3n3_user_list.py` identifica el tipo mediante el comentario de la cuenta y las bases `User-TOKEN`/`User-HWID`, antes de considerar una contraseña SSH. No abre los archivos de contraseña de las cuentas reconocidas como TOKEN/HWID ni la configuración de la clave madre de la app.

Si falta alguna base de tipos o no se puede leer, se ocultan también las claves SSH y aparece un aviso. Los logins antiguos con formato TOKEN conocido o nombres largos sin identificación se tratan con precaución y no muestran contraseñas. Cuando se perdió toda la identificación de una cuenta antigua, hay que recuperar sus metadatos; la lista no los inventa.

El selector mantiene el mismo orden y numeración que las acciones de renovar, bloquear o eliminar. Si una cuenta desaparece entre la enumeración y la lectura, conserva su posición como SIN CUENTA. Si falta el módulo de listas, se informa el problema y se evita recurrir al listado antiguo.

La consulta no crea usuarios, no cambia contraseñas, no modifica fechas ni bloqueos y no escribe archivos temporales con credenciales.

## Fechas

Se conserva la convención comercial de la lista general anterior: la fecha comercial es el día anterior al vencimiento técnico de Linux. Los días se calculan con fechas de calendario, de modo que ambas listas coinciden durante todo el día. En el último día comercial aparece VENCE HOY; al alcanzar el vencimiento técnico aparece VENCIDO.

Algunos importadores o bots anteriores guardaron fechas técnicas con una convención diferente y no dejaron una marca de procedencia. Esta versión no intenta corregir ni migrar esas fechas: solamente unifica su presentación. Si no hay información suficiente se indica DESCONOCIDA; SIN FECHA se reserva para una cuenta cuya ausencia de vencimiento pudo verificarse.

## Instalación

1. Actualizá el Manager con el paquete completo v3.66.
2. Desde el Manager, actualizá N3N3 en cada VPS a v7.18.
3. Abrí nuevamente `menu` y revisá la lista general y Usuarios TOKEN/HWID → Listar. Si tenías el menú abierto antes de actualizar, salí y volvé a entrar.

El instalador y el verificador de impacto incluyen el módulo de listas y sus dos accesos. Backend v5.55 se conserva en el Manager; esta entrega no cambia la lógica de ventas ni de renovación de Backend.

## Validación

Las pruebas utilizan cuentas, códigos y claves sintéticos en directorios aislados. El detalle y los resultados están en `PRUEBAS_v7_18_LISTAS_USUARIOS.txt`. Se comprueban la privacidad de lectura, códigos completos, selección por número, fechas, estados y anchos de 28 a 120 columnas. La revisión visual usa datos de ejemplo.

La verificación no equivale a una instalación en tu VPS: queda comprobar el aspecto con su terminal y sus metadatos reales después de actualizar.
