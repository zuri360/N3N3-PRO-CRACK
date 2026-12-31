# v6.36 — Diagnóstico real para SSL+PY + fix de robustez ENABLED=

## Contexto
El usuario confirmó que [06] SSL TUNNEL no está activado, así que el
conflicto de puertos de la v6.35 queda descartado como causa en este caso.
Sin acceso directo a su VPS, en vez de seguir adivinando, se construyó un
diagnóstico que corre EN la VPS del usuario y reporta el estado real.

## 1) Fix de robustez: ENABLED=1 en /etc/default/stunnel4
`sed -i` devuelve éxito (código 0) aunque no haya encontrado ninguna línea
para reemplazar — por eso el `|| echo ENABLED=1 > archivo` de respaldo
nunca se disparaba cuando hacía falta, Y si se disparaba sobreescribía
TODO el archivo (pudiendo borrar otras líneas). Ahora se verifica el
resultado real con `grep` después del `sed`, y si falta se AGREGA la línea
con `>>` en vez de sobreescribir todo el archivo. Aplicado en SSL+PY y en
[06] SSL TUNNEL (instalar y configurar).

## 2) Nuevo: diagnóstico completo en [04] ESTADO/PUERTOS de SSL+PY
Ahora muestra, todo de una vez:
- Estado real de `systemctl is-active`/`is-enabled` de stunnel4 (no solo lo
  que el panel cree).
- Valor real de `ENABLED=` en `/etc/default/stunnel4`.
- Si el certificado existe de verdad y su tamaño.
- El contenido real de la sección `[sslpy]` en `stunnel.conf`.
- Qué puertos están escuchando de verdad (stunnel/SSLPy).
- **Prueba de conexión TLS real, local, contra el puerto SSL configurado**
  — la misma prueba que se usó para verificar el fix de la v6.34/v6.35,
  pero corriendo directo en la VPS del usuario. Devuelve "OK: handshake TLS
  exitoso" o el error exacto de Python si falla.
- Últimas líneas de `journalctl -u stunnel4`.

Esto reemplaza la necesidad de seguir adivinando remotamente: con esto el
usuario puede mandar el resultado exacto y se sabe en qué paso específico
falla.

## Verificación hecha
- Reproducido el bug del `sed`/`ENABLED=` (doble impresión en el
  diagnóstico por un detalle de exit code de `systemctl is-enabled`) y
  corregido.
- Probado el diagnóstico completo contra un estado SSL+PY realmente
  funcionando (certificado real, stunnel4 real, Python real, conexión TLS
  real): reporta correctamente "OK: handshake TLS exitoso, version=TLSv1.3"
  y todos los demás indicadores en verde.
- Probado también contra el estado vacío/sin configurar: reporta
  correctamente cada ausencia sin romperse.
