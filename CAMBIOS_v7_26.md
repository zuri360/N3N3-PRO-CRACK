# N3N3 v7.26 / Manager v3.75 — colores de la lista general

Base: N3N3 v7.25 y Manager v3.74. Backend conserva v5.55.

## Cambio visual

La opción [05] conserva exactamente los mismos campos, espacios, orden, ancho y
cantidad de filas de v7.25. Solo cambia el color del contenido de cada cuenta:

- Verde: habilitada y vigente, con más de 2 días. También cuentas habilitadas sin fecha de vencimiento.
- Amarillo: 2 días, 1 día o vence hoy, mientras todavía no figure vencida.
- Rojo: vencida o bloqueada. El bloqueo y el estado vencido tienen prioridad.

El nombre, clave SSH guardada o código TOKEN/HWID, vencimiento, días, estado y
conexiones autorizadas conservan su contenido completo. El color se aplica al
contenido de las filas existentes; los bordes se mantienen como antes. No se
agregan leyendas, iconos, columnas ni renglones. Las continuaciones de claves o
códigos largos conservan el mismo ajuste al ancho y el color de su cuenta.

Las cuentas con estado desconocido/sin cuenta no se presentan como sanas en
verde. Se mantienen en color neutro y conservan sus avisos existentes. Una fecha
de respaldo no se presenta como fecha confirmada. Los registros V2RAY sin estado
estructurado se conservan exactamente como en v7.25.

## Sin cambios

La vista [06] CONEXIONES ONLINE conserva incluso sus colores anteriores. La
vista dedicada de selección TOKEN/HWID tampoco cambia. No se modifica la fuente
de datos ni el cálculo de vencimiento/días, las claves, el conteo de conexiones,
el limitador, CheckUser, bots, BHTTP/HCR, restauraciones ni Speedtest. No se activa
ningún bloqueo y no se cierra ninguna sesión.

## Distribución

Se actualizan las referencias de versión y el marcador esperado del módulo de
la lista para que el actualizador no acepte una copia antigua en caché como si
incluyera este cambio. Los tres instaladores contienen el mismo Install/list.
Manager v3.75 cambia su etiqueta de versión e incorpora el paquete N3N3 v7.26;
su lógica y Backend v5.55 se conservan.

Preparado y probado localmente con datos sintéticos. No instalado en una VPS ni
publicado en GitHub. Publicar los paquetes por el procedimiento habitual,
actualizar el Manager que los distribuye y luego N3N3.
