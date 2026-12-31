# N3N3 v7.38 — Descargas verificadas

El instalador, la actualización y la reparación de módulos propios verifican la firma Ed25519 del manifiesto y el SHA-256 del archivo antes de cargarlo, ejecutarlo o reemplazar la copia instalada. El verificador descargado se comprueba contra un hash incluido en el punto de entrada confiable antes de ejecutarse.

Se rechazan archivos alterados, versiones anteriores, firmas incorrectas, archivos no incluidos y rutas inseguras. Las descargas fallidas conservan la copia previa. La verificación no requiere activar el modo estricto de licencias.

Manager v3.94 incluye exactamente el mismo bundle y sirve los archivos firmados sin reescribirlos; mantiene el comportamiento anterior para versiones previas.

El primer punto de entrada debe obtenerse por un canal confiable. No se afirma protección contra root, ocultación total del código ni cobertura criptográfica de instaladores externos de terceros. El modo estricto de licencia requiere instalar el firmante privado en el Manager real; la clave privada nunca se incluye en Git ni en los ZIP.

Validación: pruebas criptográficas reales, concurrencia, cuatro arquitecturas, rechazo de descargas alteradas y todas las 24 rutas del menú principal. La evidencia de actualización y reinicio LAB acompaña la entrega. Las integraciones externas necesitan cuentas y servicios configurados para ensayos completos.
