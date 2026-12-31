# V-4.34 - Asistente IA PRO probado en contenedor

- Corrección del estado `MANT PR`: ya no imprime literalmente `$(status_dot OFF)`.
- La cabecera mantiene FECHA/HORA limpia y muestra la IA en la línea de ESTADOS para evitar cortes en terminales más angostas.
- Corrección del diagnóstico IA de RAM: ahora usa valores en MiB y porcentaje real.
- Corrección del cálculo de CPU en diagnóstico IA.
- Pruebas de navegación del Asistente IA desde menú principal, opción [24] y acceso rápido `ia`.
- Pruebas de navegación desde Herramientas/Más opciones usando `ia`.
- Se separó la carpeta IA en `ModulosIA/`, con menos de 100 archivos por carpeta para facilitar GitHub.
- El instalador descarga la IA desde `ModulosIA/` y deja fallback hacia `Modulos/` por compatibilidad.
- Se mantiene la IA dormida: no crea daemon ni procesos permanentes.
- Se conservan las funciones existentes sin modificar su comportamiento.
