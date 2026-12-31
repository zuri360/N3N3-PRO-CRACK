# v6.33 — Revert color (rompía conexión) + fix real de SSL+PY

## 1) Revertido: color en MINI BANNER PYDIRECT y en SSL+PY
Confirmado por el usuario probando en su VPS: activar color rompía la
conexión real (HTTP Custom / clientes WS). Se sacó por completo en los dos
módulos — vuelve a quedar solo la frase editable, igual que antes de la v6.32.

## 2) Bug real encontrado y corregido en SSL+PY: faltaba `cert =`
Comparando con el `ubuntu22.sh` original línea por línea: su config de
stunnel SIEMPRE incluye `cert = /etc/stunnel/stunnel.pem` dentro de la
sección. La mía no lo tenía — sin esa línea, esa sección de stunnel no
tiene certificado asignado y la terminación SSL no queda bien armada.
Agregado `cert = $STUNNEL_DIR/stunnel.pem` a la sección `[sslpy]` (mismo
archivo que ya genera `sslpy_ensure_cert()`).

## Verificación: prueba real, no solo lectura de código
Esta vez se probó con `stunnel4` real (no simulado) instalado en el
entorno de pruebas:
- `stunnel4 stunnel.conf` con la config exacta que genera el módulo:
  **"Configuration successful"**, sin errores.
- Conexión TLS real de un cliente Python contra el puerto SSL externo:
  **"TLS handshake OK: TLSv1.3"**.
- Con mi `SSLPy.py` real corriendo del otro lado (no un target falso):
  el cliente mandó una request tipo WebSocket (`Connection: Upgrade`,
  sin `X-Real-Host`, igual al payload que usa el cliente del usuario) y
  recibió de vuelta, descifrado: `HTTP/1.1 101 <strong>El Nene 2025</strong>...`
  — exactamente la respuesta esperada.
- El log de `SSLPy.py` confirmó el `CONNECT` real al destino configurado.

Esto reproduce de punta a punta lo más cercano posible a la conexión real
del usuario (TLS → stunnel → proxy Python → destino) sin tener una VPS,
y confirma que la cadena completa funciona con el fix del `cert=`.

## Pendiente / no verificable sin VPS real
No se pudo probar contra OpenSSH real ni contra el cliente Android "HTTP
Custom" específico del usuario — eso sí requiere una VPS real. Recomendado
probar de nuevo y confirmar antes de dar por cerrado del todo.
