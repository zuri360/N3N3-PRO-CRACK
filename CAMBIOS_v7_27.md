# N3N3 v7.27 · Clave SSH visible en lista general

Base: N3N3 v7.26 + Manager v3.75. Entrega: N3N3 v7.27 + Manager v3.76.
Backend conserva v5.55.

## Corrección

La ausencia de User-TOKEN o User-HWID activaba la misma precaución global que
un error real de lectura. Por eso una cuenta SSH con clave guardada aparecía
como «Oculta (identidad sin verificar)».

Ahora una base opcional ausente (FileNotFoundError al comprobar el nombre)
no impide mostrar la clave individual guardada en /etc/SSHPlus/senha/<usuario>.
La clasificación de la cuenta se conserva: GECOS, registros disponibles y
patrones TOKEN/HWID se consultan antes de considerar una clave SSH.
No se leen claves internas de cuentas identificadas como TOKEN/HWID ni la
clave maestra de la aplicación. Un archivo de clave ausente o ilegible indica
«No guardada»: no se genera ni se cambia la contraseña.

Un archivo de tipos existente pero ilegible, inválido, convertido en directorio,
un enlace roto, un error al comprobar su existencia o /etc/passwd no verificable
continúan activando la precaución. No se confunde un error de acceso con una
base opcional que no existe. No se crean bases vacías ni se cambian permisos.

## Preservación

Mismos cuatro renglones por cuenta SSH normal, ancho, etiquetas, colores y
numeración. La clave larga sigue ajustándose al ancho sin recortar caracteres.
Solo se retira de la lista general la advertencia de ocultación global que
correspondía a bases opcionales ausentes. Los avisos de errores reales se conservan.

Sin cambio en los renderizadores, estado/vencimiento, conexiones, autorizados,
no autorizados, cabecera, limitador, CheckUser, bots, BHTTP/HCR ni Speedtest.
Online y selección TOKEN/HWID conservan datos, advertencias y salida idéntica
a v7.26 en las comparaciones con bases completas y ausentes.

## Distribución y pruebas

Los verificadores del instalador, menú y actualización exigen el marcador de
este arreglo para rechazar una copia antigua de n3n3_user_list.py. Las tres
copias embebidas de Install/list coinciden. El Manager incluye el paquete
completo en bundle/, n3n3_bundle.zip y server/n3n3_bundle.zip.

422 pruebas automatizadas aprobadas, 29 específicas nuevas. Se actualizaron
tres contratos anteriores: la prueba de privacidad con metadatos ausentes
ahora conserva evidencia local del tipo; la prueba de identidad no verificable
simula un error real de lectura; y el verificador de descarga exige v7.27.
No se omitieron pruebas. Los datos de prueba y contraseñas de ejemplo son ficticios.

Validación local exclusivamente: no se instaló en un VPS, no se actualizaron
servicios reales ni se publicó en GitHub. No se confirmó la clave real de Tele.
