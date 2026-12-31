# Claro v1.17 — instalación y presentación

Esta entrega mejora exclusivamente la presentación de N3N3-CLARO-PRO y del
componente Claro integrado. Incluye recuadros adaptables, colores del estilo
N3N3 y barras que avanzan al completar etapas de la instalación.

## Paquetes completos

| Paquete | Versión del producto | Claro incluido |
|---|---|---|
| MiniScript independiente | N3N3-CLARO-PRO v1.17 | v1.17 |
| Script completo | N3N3-IA-PRO v7.07 | v1.17 |
| Manager completo | Manager v3.51, bundle N3N3 v7.07 | v1.17 |

Se incrementa la versión de Claro para que su canal detecte la actualización.
N3N3 y Manager conservan sus versiones: no se modificó su menú principal,
licencias, ventas, usuarios, seguridad ni otras funciones. Los completos de
N3N3 y Manager contienen los archivos Claro actualizados para distribución e
instalaciones nuevas; no son versiones nuevas del resto de esos productos.

## Presentación

- Bordes azules, título blanco sobre azul y opciones en cian.
- Estados correctos en verde, avisos en amarillo y errores en rojo.
- Una columna en pantallas pequeñas; dos cuando las opciones entran completas.
- Textos largos repartidos en líneas, sin recortar datos ni desbordar el cuadro.
- Barra por etapas en el instalador individual, sus componentes y el instalador
  integrado. El porcentaje representa etapas completadas, no bytes ni tiempo restante.
- Cada etapa deja su salida cerrada; los errores y las preguntas permanecen visibles.
- El 100 % aparece después de completar las operaciones obligatorias. Custom HCR
  mantiene su carácter opcional y sus avisos originales si no está disponible.

Las opciones conservan su número. BHTTP permanece en `[01]`, Custom HCR en `[09]`,
UDP Gateway en `[05]`, motor en `[06]` y actualización de Claro en `[10]`.
Los puertos sugeridos siguen siendo 8080, 8880 y 7400 respectivamente. El resumen
del instalador los identifica como recomendaciones; no los declara activos.

## Publicar y actualizar instalaciones existentes

1. Descomprimir el ZIP del MiniScript y publicar **el contenido de su carpeta** en
   la raíz de `main` del repositorio privado `zuri360/N3N3-CLARO-PRO`.
   Conservar todos los archivos operativos, `bin/`, sus `.sha256`, `VERSION` y
   `UPDATE_MANIFEST.sha256`. Publicar el conjunto en un mismo commit, sin editar
   los archivos operativos después de calcular el manifiesto.
2. En el canal de actualizaciones Claro del Manager, elegir `[03] PROBAR / BUSCAR
   VERSION` y `[04] SINCRONIZAR AHORA`. Confirmar que publique **v1.17**.
   Se conservan el repositorio, la rama y el token que ya configuraste.
3. En el MiniScript instalado, abrir `menu2` y utilizar `[10]` para actualizar.
4. En el Claro integrado, abrir Protocolo Claro desde N3N3 y utilizar también `[10]`.
   Volver a abrir ese menú después de terminar para ver la nueva presentación.

El Manager v3.51 existente ya admite este canal; para distribuir la mejora visual
no hace falta cambiar su código. Su ZIP completo se incluye como copia del conjunto
con el MiniScript y las copias del bundle sincronizadas.

En una VPS ya operativa, usar el actualizador de Claro `[10]`. No hace falta
reinstalar el script completo ni usar `[06] ACTUALIZAR MOTOR` para esta mejora.
Copiar solamente el ZIP nuevo de N3N3 o actualizar sus archivos generales no
sustituye la actualización del runtime Claro que ya esté instalado.

## Funcionamiento conservado

Se mantienen los binarios, perfiles OPTIMIZADO/TURBO, destinos SSH/OpenVPN/SOCKS,
buffers, redirecciones, lectura de configuraciones, comprobación de puertos y
confirmaciones antes de liberar un puerto ocupado. No se añaden reglas de firewall.
El arranque automático y el supervisor de la versión anterior no cambian.
Los helpers de dibujo están incorporados en los archivos existentes: no requieren
instalar una librería gráfica ni añadir un servicio permanente.

## Comprobación

Se ejecutaron las 22 pruebas existentes de activación, configuración, puertos,
supervisión y reversión, y pruebas aisladas de instaladores ante éxitos y fallos.
Se compararon las funciones operativas con v1.16 y se verificaron los binarios
byte a byte. El canal del Manager aceptó los 28 archivos del manifiesto v1.17.

Se verificaron menú, HCR y ambos instaladores a 40, 80 y 100 columnas; las pruebas
del menú también incluyen 24, 60 y 120. Las vistas PNG usan salida real del dibujo
con estados simulados. No representan una instalación ni una prueba de velocidad
en una VPS real.

Los ZIP se comprueban por integridad y se acompañan de sus sumas SHA-256.
