# N3N3 v7.08 · Claro v1.18 · Manager v3.52

Esta entrega contiene dos correcciones de presentación: el instalador N3N3
adaptable y la limpieza al entrar a Claro y cambiar de submenú.

## Instalador N3N3

Los recuadros, títulos, textos y barra calculan el ancho visible de la terminal,
incluidos los acentos y códigos de color. Se conserva el logo pixelado cuando
entra y se muestra un encabezado compacto en pantallas pequeñas. La pantalla
de finalización también ajusta su contenido al ancho disponible.

Se mantienen las etapas, porcentajes, preguntas, comprobaciones, descargas y
acciones de instalación. La modificación es visual; no cambia la configuración
del sistema ni la lógica de los servicios.

## Entrada a Claro

Al entrar a `[16] PROTOCOLO CLARO`, el acceso integrado limpia la vista anterior.
Claro v1.18 aplica esa misma limpieza al cambiar entre su menú y los submenús
BHTTP, HCR, UDP y demás pantallas existentes.

La limpieza restablece el origen y los márgenes de dibujo, borra la pantalla y
el historial visual anterior del terminal y vuelve al inicio. Solo se ejecuta
con salida interactiva; no agrega secuencias a salidas redirigidas. No borra
archivos de log ni utiliza un reinicio completo de la terminal.

## Alcance conservado

El diseño y las opciones del menú principal de N3N3 permanecen iguales; solo
actualiza su versión visible. Se conservan puertos, destinos, redirecciones,
perfiles OPTIMIZADO/TURBO, binarios, usuarios, licencias, bots, seguridad y
supervisión de servicios. El Manager cambia su identificador de entrega y
distribuye el bundle actualizado; su lógica permanece igual.

Las nuevas versiones permiten que los actualizadores detecten la entrega.
Los paquetes son completos e incluyen las mejoras anteriores.

## Cómo actualizar

1. Publicar el contenido del MiniScript v1.18 en la raíz de `main` del repositorio
   Claro. Incluir todos los archivos, `bin/`, `VERSION` y
   `UPDATE_MANIFEST.sha256` en el mismo commit.
2. Actualizar el Manager con su completo v3.52 usando su procedimiento habitual.
   En su canal Claro, buscar versión y sincronizar; debe publicar v1.18.
3. Actualizar N3N3 mediante su opción habitual a v7.08. Las nuevas instalaciones
   también recibirán el instalador adaptable desde el bundle del Manager.
4. En las VPS que ya tienen Claro instalado, entrar a Protocolo Claro y usar
   **`[10]` para actualizar a v1.18**. Hacer lo mismo desde `menu2` en el
   MiniScript independiente. Salir y volver a abrir el menú al terminar.

En la captura original figuraba Claro v1.16 instalado y v1.17 disponible.
Actualizar N3N3 corrige la limpieza de entrada, pero el runtime de Claro ya
instalado necesita su actualización `[10]` para corregir todos sus submenús.
No hace falta reinstalar motores ni usar `[06] ACTUALIZAR MOTOR` por este cambio.

## Validación

Se comprobó la presentación con diferentes anchos de terminal y se comparó el
código de instalación contra la base. Las pruebas de terminal reprodujeron
restos del historial y un origen de dibujo desplazado; la nueva secuencia
limpió esos casos. La captura por sí sola no determina el estado exacto que
tenía la terminal de la VPS.

Se ejecutaron las pruebas existentes de control de Claro en directorios
temporales y la validación del canal de actualizaciones. Los ZIP se verifican
por integridad y se entregan con SHA-256. Las pruebas son locales y aisladas;
no se ejecutó una instalación ni se modificaron servicios en tu VPS.
