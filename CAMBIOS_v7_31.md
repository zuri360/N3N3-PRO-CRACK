# N3N3 v7.31 · Limpieza automática oculta

Base exacta: N3N3 v7.30 / Manager v3.79. Entrega: N3N3 v7.31 / Manager v3.80.
Backend v5.55 y motor de limpieza conservados.

## Único cambio funcional

La limpieza automática posterior a una actualización verificada sigue ejecutándose
con los mismos criterios y restricciones, pero no construye ni muestra su interfaz,
barra, resultados ni preguntas. No se convierte en una tarea asíncrona: la actualización
espera a que termine igual que antes. Los mensajes de esa fase se guardan en el registro
de impacto existente; el resultado completo continúa en
`/var/lib/n3n3-ia-pro/cleanup/last.json`.

El informe de actualización, sus errores y el ENTER normal de finalización quedan
visibles y funcionan como antes. La limpieza no se ejecuta si la actualización está
incompleta. Si falla la limpieza, no se declara una limpieza exitosa y se conserva el
diagnóstico en el registro; no se bloquea una actualización ya verificada. Una ruta
de registro no utilizable impide ejecutar esa fase, conservando los archivos.

Desde Optimización > Limpieza, todo sigue visible: menú, análisis, confirmación
LIMPIAR, avisos, resultados y regreso a Limpieza. No cambia el alcance del borrado,
la retención de respaldos, los controles, las cuentas, contraseñas ni servicios.

## Compatibilidad al actualizar desde v7.30

El módulo nuevo ya no muestra ninguna tarjeta automática. Un actualizador v7.30 que
ya empezó a ejecutarse conserva su propia función en memoria y puede imprimir una
última vez el encabezado de texto `LIMPIEZA SEGURA POST-ACTUALIZACION` antes de llamar
al módulo nuevo. Ese texto desaparece cuando la ejecución comienza con el actualizador
v7.31. No se intenta alterar ni reiniciar un proceso de actualización en curso.

## Validación

645 pruebas N3N3: las 616 de la entrega anterior más 29 específicas de ejecución
silenciosa, registros, protección de archivos, menú manual y llamadas del actualizador.
Además se vuelven a ejecutar 14 pruebas de integridad/distribución del Manager.
Las pruebas usan directorios temporales y comandos sustituidos: no se instala ni se
limpia una VPS real. Se comparan el motor de limpieza y sus funciones manuales con la
base, y se validan versiones, sintaxis, ZIP completos y ambas copias internas del bundle.
Los resultados efectivos están en REGRESION_v7_31.json y VALIDACION_TOTAL_v7_31.json.
