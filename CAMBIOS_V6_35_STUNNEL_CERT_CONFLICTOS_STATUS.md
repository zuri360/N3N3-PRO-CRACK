# v6.35 — Fixes basados en pruebas reales en VPS

## 1) [06] SSL TUNNEL: nunca generaba certificado (bug grave, real)
"INSTALAR STUNNEL" solo instalaba el paquete. "CONFIGURAR PUERTO" escribía
la sección `[sshssl]` pero SIN `cert =` y sin generar ningún certificado en
ningún lado del flujo. Por eso "Acción finalizada correctamente" no
significaba que SSL funcionara — nunca pudo, porque no había certificado.
Fix: se genera el certificado real (mismo método que SSL+PY) y se agrega
`cert = /etc/stunnel/stunnel.pem` a la sección. Además, ahora verifica con
`ss -ltn` que el puerto realmente quedó escuchando antes de decir "OK" —
si no, avisa la causa más probable (puerto ya usado por otra sección).

## 2) SSL+PY "no conecta": detectado el motivo real con prueba en VPS
La causa más probable: SSL+PY por defecto usa el puerto 443, el mismo que
[06] SSL TUNNEL si ya lo configuraste ahí (como en la captura que mandaste).
Dos secciones de stunnel no pueden compartir el mismo puerto — una de las
dos queda sin escuchar, en silencio. Antes, mi código solo chequeaba que el
proxy Python arrancara, sin verificar que STUNNEL realmente bindeara el
puerto SSL — por eso decía "SSL+PY activo" aunque el puerto real no
escuchaba. Ahora verifica los dos lados (Python Y stunnel) y, si stunnel no
bindeó, dice la causa probable y cómo resolverlo (cambiar puerto o liberar
el 443 en [06]). Mismo fix aplicado al indicador de estado en MODO CONEXION.

## 3) [13] WEBSOCKET/REDIR. PY seguía marcando puerto activo tras desactivar
`stop_all_py()` paraba el servicio pero nunca borraba el archivo `.conf`
guardado, y el indicador de puerto lee esos archivos sin chequear si el
servicio sigue corriendo. Fix: ahora `stop_all_py()` también borra los
`.conf`, así el indicador vuelve a "PORT: --" correctamente al desactivar.

## 4) MINI BANNER PYDIRECT: ahora opción directa en el menú principal
Antes había que entrar primero a [01] PDIRECT/WEBSOCKET. Ahora es [02] del
menú principal de PROXY SOCKS/PYTHON y WEBSOCKET/REDIR. PY directamente,
igual de accesible que en SSL+PY. Sigue también disponible dentro de
PDIRECT/WEBSOCKET por si se navega por ahí.

## Sobre Ubuntu 20
Confirmado por las pruebas del usuario: tanto el script original como el
sistema probado funcionan en Ubuntu 20 (ya estaba en la lista de SO
soportados de SSL+PY desde la v6.32).

## Verificación hecha
- Reproducido el conflicto de puertos exacto (dos secciones de stunnel
  compitiendo por el mismo puerto) con `stunnel4` real: confirmado que
  antes se reportaba éxito falso, y ahora se detecta y avisa correctamente.
- `stop_all_py`: simulado el borrado de `.conf`, confirmado que el
  indicador vuelve a "--".
- Render del nuevo menú de PDirect: 6 filas, bordes consistentes.
- Dispatch de opciones 1-10 + 0 sin huecos ni duplicados.
- 129 entradas de `_mdls` resuelven, 174 archivos bash sin errores de
  sintaxis.
