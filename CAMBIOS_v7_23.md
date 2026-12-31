# N3N3-IA-PRO v7.23 — Cabecera principal en una sola línea

Base exacta: N3N3 v7.22 + Manager v3.71. Entrega: N3N3 v7.23 + Manager v3.72.
Backend v5.55 conservado. No se desplegó en una VPS ni se modificaron sesiones reales.

## Cambio solicitado

Se quita del menú principal la fila azul «CLIENTES CONECTADOS / CONEXIONES ESTABLECIDAS».
Se recupera una sola fila blanca con ONLINE, VENCIDOS, BLOQ, NO AUT. y TOTAL, en ese orden.

Ejemplo ilustrativo (no es una medición de tu VPS):

```text
USUARIOS ONLINE:1   VENCIDOS:14   BLOQ:2   NO AUT.:5   TOTAL:35
```

ONLINE cuenta usuarios conectados, no la suma de sus sesiones.
NO AUT. suma conexiones activas que superan el límite de cada usuario. Si una cuenta
permite 1 y tiene 5 activas, aporta 4. El cupo libre de otra cuenta no compensa ese exceso.
Un límite 0 conserva su significado «Sin límite» y no genera excedentes.

La fila se adapta al ancho: VENCIDOS puede abreviarse a VENC; en terminales muy
estrechas se usan ON, V, B, NA y T. No se añade un renglón ni se recortan números.
Una terminal demasiado pequeña incluso para los valores compactos pide «AMPLIAR TERMINAL».
Un «?» indica que no se pudo verificar el dato; no se convierte un fallo de lectura en cero.

## Alcance

El cambio funcional se limita al menú principal y a una lectura de resumen opcional
(--mode header) en el lector existente. El modo --mode summary y las vistas general,
online y TOKEN/HWID conservan su comportamiento. Gestión de usuarios no se modifica.
El motor de sesiones, limitador, CheckUser, bots y restauración Rufus conservan sus bytes.
No se cambian límites ni se habilitan bloqueos. La regla de reconexiones sigue siendo la de v7.22.

Los demás archivos modificados llevan únicamente metadatos de versión y copias de
los instaladores embebidos sincronizadas. El Manager cambia versión/fecha y su paquete
N3N3; su lógica y los componentes Backend/Claro se conservan.

## Instalación

Subir el contenido de cada ZIP a su repositorio correspondiente, conservando su estructura.
Usar primero la actualización habitual del Manager v3.72 y después N3N3 v7.23.
Abrir de nuevo el menú para cargar el código nuevo. Estos archivos no se han subido
a GitHub ni instalado remotamente durante esta entrega.

## Verificación

277 pruebas de regresión aisladas aprobadas, incluidas 20 nuevas de cabecera.
Cuentas, procesos y conexiones simulados: no son una prueba en la VPS real.
Revisiones de sintaxis Bash, compatibilidad Python 3.7, preservación de archivos,
inventario y equivalencia de copias. Consultar los registros adjuntos.
