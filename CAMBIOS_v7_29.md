# N3N3 v7.29 / Manager v3.78 — limpieza integrada y ampliada

Base exacta: N3N3 v7.28 y Manager v3.77. Backend permanece en v5.55.

## Presentación

La opción [23] de Optimización conserva su ubicación. El limpiador ahora dibuja
recuadros dobles, banda azul, título, marca de reventa cuando está configurada,
colores y ancho adaptable con las mismas reglas y paleta del menú principal.

La pantalla inicial muestra uso del disco, espacio libre, estimación por categorías
y cantidad de archivos. No vuelca rutas largas ni advertencias técnicas al inicio.

- [01] Limpiar ahora: solicita escribir LIMPIAR y revalida el plan confirmado.
- [02] Ver detalle: archivos candidatos, respaldos conservados y avisos, paginados.
- [03] Qué ocupa el disco: inventario limitado de carpetas y archivos grandes,
  únicamente informativo. No transforma archivos grandes en candidatos de borrado.
- [00] Volver: no borra ni escribe un registro de limpieza.

## Alcance ampliado

- Copias cifradas locales registradas por el módulo N3N3 en
  `/root/SSHPLUS_BACKUPS/automaticos`: conserva la última por familia/tipo/VPS.
  Requiere SHA256 coincidente, formato de archivo cifrado reconocido, informe
  finalizado con RESULTADO=OK, identificación consistente y entrega sin error.
  También cuentan las copias creadas con el botón del propio módulo que se guardan
  en esa carpeta. No se modifica su configuración de retención ni se accede a MEGA.
- Cachés de descargas pip (http, http-v2, wheels) y npm (_cacache, _logs): solo
  archivos de más de 7 días, privados y no detectados en uso. No se borran paquetes
  instalados, node_modules, site-packages, .npmrc ni autenticaciones de WhatsApp.
- Registros propios de N3N3: conserva los 3 más recientes de cada tipo y todos los
  de los últimos 7 días; no trunca archivos abiertos ni registros del sistema.
- Más temporales exactos del instalador, siempre de más de 24 horas y sin uso.
- WhatsApp: acepta versiones de su familia de manifiestos cuando mantienen el
  formato 1, destinos permitidos y hashes verificados. Un formato distinto no se
  borra a ciegas. Se conserva cobertura de respaldos incrementales por componente.
- `/var/log`: se reconoce el caso de padre root con grupo administrativo syslog/adm
  y escritura de grupo; no se cambian permisos. Los subdirectorios y archivos
  candidatos mantienen las comprobaciones de propietario, tipo y permisos.

## Protección y límites

No se vacía /tmp global, no se desinstalan paquetes, no se ejecuta autoremove,
no se recortan journals ni logs activos, no se reinician servicios y no se limpian
carpetas de clientes por tamaño. Las copias externas al registro `automaticos`,
clones, importaciones Rufus, archivos activos, credenciales y nube quedan fuera.

La comprobación de una copia cifrada valida estructura, informe y SHA256; NO es
una prueba de descifrado/restauración. Si una familia no pasa los controles, se
conserva. La cantidad recuperable depende de residuos reales y puede ser cero.

La limpieza automática sigue exigiendo una actualización completa, informe
individual reciente y versión instalada coincidente. Las actualizaciones fallidas
no habilitan el borrado. El resumen final muestra el resultado; el detalle queda
en `/var/lib/n3n3-ia-pro/cleanup/last.json`.

Se actualizan referencias de versión, marcador de módulo y copias embebidas del
instalador. No se modifica la lógica de usuarios, claves SSH, listas, sesiones,
limitador, CheckUser, bots, BHTTP/HCR, generador de backups ni Backend.

## Validación

570 pruebas principales más 11 comprobaciones adicionales de actualización/red:
581 pruebas distintas, sin fallos. Incluye 69 pruebas específicas nuevas.

Prueba adicional con archivos sintéticos: 10 archivos / 37.781.504 bytes en bloques
eliminados; última copia y archivo de cliente conservados; segunda ejecución sin
nuevos borrados. Es una prueba aislada, no una medición del VPS del usuario.

No se instaló, no se limpió ninguna VPS real y no se publicó en GitHub.
