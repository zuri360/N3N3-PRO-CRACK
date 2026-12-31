# v6.37 — Fix de reinicio + diagnóstico con prueba completa (no solo handshake)

## Hallazgos de los logs reales que mandó el usuario

### 1) "Current command vanished from the unit file" (bug real, confirmado)
En `sslpy_start()`, el archivo `.service` se reescribía ANTES de parar el
servicio anterior. Si systemd todavía tenía la unidad corriendo y el
archivo cambiaba debajo, larga ese error y la transición queda sucia.
Fix: ahora primero se para/limpia la instancia anterior, y RECIÉN
DESPUÉS se reescribe el archivo de unidad.

### 2) El diagnóstico de la v6.36 solo probaba el saludo TLS, no los datos
Por eso en el log de stunnel del usuario aparecía "Connection reset: 0
byte(s) sent to TLS, 0 b[ytes] received" justo cuando corrió el
diagnóstico — era la prueba misma cerrándose sin mandar nada, no un error
real de su instalación. Ahora la prueba manda un request real (igual al
que mandaría un cliente real) y ESPERA la respuesta antes de cerrar.
Probado: contra una instalación real (certificado real, stunnel real,
Python real) ahora reporta "OK: TLS TLSv1.3, respuesta recibida: HTTP/1.1
101 ..." en vez de solo confirmar el saludo.

### 3) Destino guardado como "22" en vez de "127.0.0.1:22"
En los logs aparecía alternando "Listen 127.0.0.1:80 -> 22" y "...->
127.0.0.1:22" — si se escribe solo el número de puerto sin el host, el
motor Python lo toma como un nombre de host literal "22" (falla la
conexión al destino real). Ahora `sslpy_custom_setup()` detecta esto y lo
completa solo a `127.0.0.1:<puerto>`, avisando que lo hizo.

## Conclusión de los logs del usuario (lo bueno)
Con el diagnóstico de la v6.36 ya se había confirmado: certificado OK,
sección `[sslpy]` bien armada, AMBOS puertos (443 de `[sshssl]` y 444 de
SSL+PY) escuchando sin pisarse, servicio activo y habilitado. La cadena
de SSL+PY en sí está funcionando — confirmado ahora también con la prueba
completa (no solo handshake) en sandbox.

## Pendiente de aclarar con el usuario
La última captura que mandó muestra fallas conectando a
"recargas.personal.com.ar:80" — un dominio de TERCEROS, no la IP/dominio
de su propia VPS. Esto puede ser una prueba de otra cosa (ej. algún
esquema de datos gratis vía un dominio de operadora) sin relación directa
con SSL+PY. Hace falta confirmar si está probando SSL+PY apuntando
directo a su VPS en el puerto 444 con SSL activado en el cliente, o si
esa captura es de otra prueba.
