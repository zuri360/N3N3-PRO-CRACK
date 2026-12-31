# N3N3 v7.28 · Limpieza segura de disco

Base: N3N3 v7.27 / Manager v3.76. Entrega: **N3N3 v7.28 + Manager v3.77**.
Backend permanece en **v5.55**, sin cambios de código ni archivos del paquete.

## Acceso manual
En el submenú **Optimizar VPS / Red** del menú principal se agrega **[23] Limpieza segura de disco**.
No se renumeran las opciones anteriores. El menú propio de `optimizar_vps` agrega **[12]** para la misma función.
Primero se muestran categorías, archivos candidatos, espacio estimado y respaldos que se conservarán.
Para eliminar hay que escribir **LIMPIAR**. ENTER cancela. Volver a analizar no borra nada.

## Al actualizar
La limpieza se ejecuta **después** de que el instalador haya terminado correctamente y exista un informe individual completo con cero pendientes, antes del ENTER final del actualizador.
Se cubren actualización normal, ruta puente y ejecución directa del instalador N3N3-PRO sobre una instalación existente.
En la primera transición desde v7.27, el nuevo verificador puede realizar la limpieza aunque siga ejecutándose el actualizador anterior; su resumen queda en el log de impacto y `cleanup/last.json`.
El nuevo actualizador presenta el resumen de limpieza en la terminal.

Una actualización fallida/parcial no autoriza limpieza automática. Consultar impacto o el último informe no limpia.
Una advertencia de limpieza no se convierte en éxito del instalador ni oculta un error de actualización.
La finalización directa comprueba estado, no añade una nueva sincronización ni reparación de servicios.

## Qué elimina y qué conserva
- Copias automáticas reconocidas de `usuarios.db`: conserva la más reciente y exige base actual y respaldo no vacíos y con formato válido.
- Respaldos de actualización propios de CheckUser: conserva el último por runtime y verifica metadatos, SHA256 y coincidencia del código actual.
- Respaldos de actualización de WhatsApp: conserva cobertura recuperable más reciente por archivo/componente. Una copia incremental no reemplaza a otra que cubre archivos diferentes.
- Paquetes `.deb` descargados en la caché de APT, con bloqueo exclusivo y sin archivos en uso. No elimina paquetes instalados, ni ejecuta APT, DPKG, PIP o autoremove.
- Temporales regulares reconocidos del instalador en `/tmp`, mayores de 24 horas y sin uso. No recorre ni vacía `/tmp` completo.
- Registros propios de instalación/actualización/optimización mayores de 30 días; conserva como mínimo los 10 más recientes por tipo, además de los recientes.

**La política es un último respaldo por componente, no un único archivo global.** Si la última copia no se puede validar, hay una actualización revertida, un bloqueo ocupado o datos dudosos, se conserva ese grupo.
No elimina copias manuales, copias cifradas de nube, Rufus, clones, carpetas de clientes, bases activas, contraseñas, TOKEN/HWID, autenticaciones de bots, configuraciones, claves del sistema, módulos instalados ni archivos ajenos.
No borra el journal ni registros del sistema, no purga servicios, no cambia swap/red ni reinicia servicios.
No limpia archivos simplemente por su extensión ZIP/TAR, por su tamaño o por tener la palabra backup.

## Registro
`/var/lib/n3n3-ia-pro/cleanup/last.json` conserva el último resultado con permisos privados: archivos eliminados, bloques liberados, respaldos retenidos y advertencias. La lista de rutas y avisos tiene límites para que el registro no crezca indefinidamente.
El tamaño presentado es una estimación por bloques asignados a los archivos, no una medición de ahorro en una VPS real.

## Conservación de funciones anteriores
Se preservan la clave SSH visible, los colores y formato compacto de lista general, Conexiones online, cabecera NO AUT., limitador, CheckUser, bots, BHTTP/HCR y el arreglo de dependencias Speedtest.
El motor de limpieza no modifica esas funciones. Los cambios del instalador son despliegue del módulo, versionado, copias embebidas y finalización verificada.
La función histórica separada de limpiar paquetes no se ejecuta desde esta nueva limpieza.

## Validación y despliegue
Pruebas en archivos temporales aislados; no se ejecutó esta limpieza en una VPS del usuario.
Se verifican retención, cancelación, symlinks/hardlinks, permisos, bloqueos, archivos ocupados, cambios entre vista previa y ejecución, informe fallido/incompleto, fuentes activas y versiones.
Publicar primero el Manager que contiene el nuevo bundle; luego actualizar N3N3 por el procedimiento habitual.
Esta entrega no incluye publicación en GitHub ni instalación remota.
