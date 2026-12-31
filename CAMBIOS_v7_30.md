# N3N3 v7.30 · Limpieza: opción 01 sin salida silenciosa

Base exacta: N3N3 v7.29 + Manager v3.78. Nueva distribución: N3N3 v7.30 + Manager v3.79; Backend v5.55 sin cambios.

## Causa reproducida

En `n3n3_cleanup --menu`, la rama de `1`, `01` o `LIMPIAR` hacía `return 0` cuando `plan` estaba vacío. El módulo terminaba sin mensaje y el menú externo mostraba su pausa. No había una limpieza ejecutándose ni un fallo de disco: no existían candidatos dentro de las categorías permitidas.

## Cambio de navegación

- Con cero candidatos, muestra una tarjeta `SIN RESIDUOS PARA ELIMINAR`, indica 0 archivos / 0.0 B, espera ENTER y vuelve al menú de Limpieza. No ejecuta el borrado ni sobrescribe el último informe.
- Con candidatos, mantiene la vista previa y exige `LIMPIAR`. Cancelar muestra una tarjeta y vuelve a Limpieza; no borra.
- Tras ejecutar, mantiene el resultado visible hasta ENTER, vuelve a analizar y regresa a Limpieza. Los archivos del nuevo análisis requieren otra confirmación.
- Errores controlados se muestran en una tarjeta, sin simular éxito ni afirmar que un trabajo parcial se deshizo. ENTER permite volver a analizar antes de un reintento.
- Se limpia la pantalla antes de la confirmación y las tarjetas de estado; se conservan paleta, bordes y ancho adaptable.
- 0 / 00 o ENTER en el selector principal salen. EOF / Ctrl+C al leer conservan el cierre seguro existente.

## Alcance preservado

No se amplió el conjunto de archivos borrables ni cambió la retención. El planificador, verificación, bloqueos, ejecución de borrado y validación del informe automático se mantienen iguales, excepto la versión del informe. Tampoco se cambian usuarios, claves, cuentas, listas, protocolos, bots, CheckUser, limitador ni servicios.

`Qué ocupa el disco` continúa siendo solo un inventario. El tamaño de `/var/log` no equivale a espacio descartable. Los archivos `.journal` y registros del sistema permanecen excluidos; esta corrección NO agrega borrado de journal ni modifica su retención.

La ejecución `--auto` sigue sin preguntas y solo con un informe completo de la actualización. Las pausas y el retorno al submenú se aplican únicamente a `--menu`.

## Pruebas y límites

Se reproduce el fallo original con una carpeta aislada sin candidatos. Las pruebas nuevas cubren la navegación vacía, cancelación, confirmación, errores controlados, archivos que cambian después de la vista previa, datos protegidos, informes automáticos completos/incompletos y terminal interactiva mediante PTY. Consultar los resultados efectivamente ejecutados en el paquete de validación.

No se accedió a la VPS ni se ejecutaron borrados remotos. No se publicó en GitHub. Las pruebas de borrado usan exclusivamente archivos de prueba temporales.
