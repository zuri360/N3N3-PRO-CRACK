# N3N3-CLARO-PRO v1.5

## Motor BHTTP binario

Se agregó al motor propio la interfaz TCP binaria observada en `base.apk`
(Frontera VPN 1.0.20), sin tokens VT/DT y sin depender de binarios o repositorios
de terceros.

- Cabecera: modo (1), SID (16), secuencia big-endian (8), longitud (4).
- Respuesta: estado (1), longitud big-endian (4), cuerpo.
- Modos: PROBE 0, UPLOAD 1, DOWNLOAD 2, BATCH 3 y ACK 4.
- Probe BHP1 y validación de integridad.
- XOR por bloques derivado mediante SHA-256 de SID, modo, secuencia,
  dirección y contador.
- Registro de sesión mediante UPLOAD, secuencia 0 y cuerpo vacío.
- Reordenamiento de uploads concurrentes antes de escribir en SSH local.
- Descarga batch de ocho posiciones, retención para reintentos y ACK.
- Backend limitado a SSH local configurable; no es un proxy abierto.

El transporte HTTP/JSON N3BHTTP anterior, HTTP Upgrade, CONNECT, TLS,
OpenVPN/SOCKS, métricas, logs, systemd y UDPGW independiente se conservan.

La compatibilidad se validó contra un cliente de prueba construido desde el
contrato recuperado del bytecode de la APK. La prueba final en un teléfono real
debe realizarse antes de declarar compatibilidad definitiva con esa aplicación.

