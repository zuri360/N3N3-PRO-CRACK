# N3N3-IA-PRO v7.25 — Lista general y Conexiones online separadas

Base: N3N3 v7.24 + Manager v3.73. Entrega: N3N3 v7.25 + Manager v3.74.
Backend v5.55 sin cambios.

## [05] Lista general
Ficha compacta de administración: número/tipo/nombre una sola vez; clave SSH
guardada; vencimiento comercial y días disponibles; cuenta habilitada/bloqueada;
y conexiones autorizadas. No incluye sesiones, métodos ni conexiones excedentes.
Una cuenta SSH habitual ocupa cuatro renglones, más el separador entre cuentas.
Si un alias realmente difiere del login, conserva ambos en el mismo encabezado.
No convierte mayúsculas/minúsculas del usuario real.

La clave procede del archivo local de esa cuenta SSH: no se genera, no se cambia,
no se deduce de un hash y no se verifica contra una conexión real en esta entrega.
Si no está guardada se indica «No guardada». Si la identidad no se puede verificar,
se conserva la protección existente. TOKEN/HWID muestran su código completo,
no su clave interna compartida. Las credenciales solo aparecen en la lista general,
no en online. Se conservan totales, bloqueados, vencidos, valor y datos V2RAY.

## [06] Conexiones online
El menú principal se llama solamente CONEXIONES ONLINE. La ficha muestra
número/tipo/nombre y días, Conex. (establecidas), Aut. (autorizadas), No aut.
(excedentes), duración aproximada y método observado. Una cuenta SSH habitual
ocupa tres renglones. No muestra clave, fecha de vencimiento ni estado de bloqueo.
Si hay varias sesiones, la duración corresponde a la más antigua y se rotula
«Sesión mayor aprox.». Un método o tiempo no comprobado dice «Sin verificar».

Ejemplo: cinco conexiones activas con una autorizada muestra No aut.: 4.
El total de excedentes se suma por cuenta, nunca restando límites globales.
El límite cero mantiene su significado «Sin límite». Sin datos fiables no se
muestra un cero ficticio. Solo la evidencia positiva aparece en la lista online;
las cuentas sin evidencia suficiente y sin sesiones confirmadas figuran aparte,
bajo «SIN VERIFICAR · no contados como online».

## Tamaño y alcance
Ambas vistas tienen un ancho máximo de 72 columnas. En terminales más angostas
se distribuyen los campos sin cortar números, claves, alias ni códigos largos.
Los cuatro/tres renglones describen fichas SSH con valores de longitud normal;
credenciales/códigos extensos y terminales angostas requieren más renglones.
Los excedentes de una cuenta se resaltan en rojo. La selección específica
TOKEN/HWID de otros menús mantiene íntegra su vista anterior y su numeración.

No se modificó el lector de cuentas, la clasificación SSH/TOKEN/HWID, el cálculo
de días o límites, el motor de sesiones, el limitador, CheckUser, bots, BHTTP/HCR
ni las restauraciones Rufus. La cabecera blanca de v7.23 y el arreglo de Speedtest
de v7.24 se conservan. Este cambio no activa bloqueos ni cierra conexiones.
El instalador y el verificador exigen la nueva marca del módulo de listas para
no anunciar este cambio con un renderer anterior descargado de una caché.
Se sincronizan las versiones y el Install/list embebido de las tres variantes.

## Validación y distribución
364 pruebas automatizadas de regresión, sin fallos ni omisiones; 36 nuevas para
estas vistas. Se mantienen las pruebas anteriores de conteo y privacidad y se
actualizan únicamente las expectativas de etiquetas que cambian deliberadamente.
Se comprueba sintaxis Bash/Python 3.7, igualdad del recolector y funciones previas,
los instaladores embebidos, archivos críticos y coherencia de las copias del Manager.
Las pruebas usan cuentas ficticias y no ejecutan una actualización en una VPS.

No se publicó en GitHub ni se instaló esta versión remotamente. Publicar los
contenidos de los paquetes en sus respectivos repositorios y actualizar primero
el Manager, después N3N3, mediante el procedimiento habitual.
