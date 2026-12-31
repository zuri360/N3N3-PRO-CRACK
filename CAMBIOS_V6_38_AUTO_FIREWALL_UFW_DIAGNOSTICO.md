# v6.38 — Apertura automática de firewall + estado de UFW en el diagnóstico

## Hipótesis principal para "no conecta desde afuera"
El diagnóstico de la VPS corre por loopback (127.0.0.1), así que pasa por
arriba de cualquier firewall. Si UFW está activo y el puerto SSL+PY nunca
se abrió ahí (era un paso manual separado, [07]), las conexiones LOCALES
dan bien pero las de AFUERA (el celular real) se quedan sin respuesta.

## Fix
- `sslpy_start()` ahora abre el puerto en UFW automáticamente al activar
  SSL+PY (si UFW está instalado), en vez de depender de que el usuario
  visite [07] por separado.
- El diagnóstico ([04] ESTADO/PUERTOS) ahora muestra el estado real de UFW
  y si el puerto SSL específico aparece permitido o no.
- Aviso explícito: si la VPS tiene firewall del PROVEEDOR (panel de la
  empresa, separado del sistema operativo), hay que revisarlo ahí también
  — esto el script no lo puede ver ni controlar.

## Nota pendiente sobre el caso del usuario
El usuario describe una cadena de conexión vía un dominio de operadora
("recargas.personal.com.ar", bug host gratis) que rota hacia su propia
infraestructura ("nenenet.com.ar", header Backend:). Esa parte de la
cadena es responsabilidad de su propio CDN/balanceador, no de este script
-- SSL+PY solo controla lo que pasa DENTRO de la VPS (stunnel + Python en
los puertos configurados). Falta confirmar si ese sistema externo apunta
al puerto 443 o al 444 en esta VPS específica, dato clave para saber si
el puerto elegido en SSL+PY es el correcto para esa cadena en particular.
