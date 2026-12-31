# Core v7.77 - SlowDNS apps: -ns-name configurable por reseller

## Por que
El motor de apps (N3N3-Tunnel) se lanzaba con `-ns-name ${APPS_DOMAIN}`, es decir
anunciaba como NS el propio dominio/apex de la zona de apps. El script esta
instalado en muchas VPS y cada reseller tiene su dominio y su NS; si la delegacion
de un reseller apunta el NS a OTRO nombre (uno con registro A), forzar
`-ns-name = apex` podia hacer que algun resolver con chequeo de delegacion
objetara el apex (NS sin A).

## Que cambia
- Nuevo valor configurable **APPS_NS** = lo que el server pasa en `-ns-name`.
- **Default = el dominio de apps de cada VPS** (APPS_DOMAIN). O sea: el mismo
  comportamiento de v7.76 para quien no lo toque. No queda atado a ningun NS fijo.
- Se puede poner un NS realmente delegado distinto del apex (ej. el reseller que
  separa `slowXX.sudominio` del apex de la zona).
- Preguntado en [01] INSTALAR y en [03] CAMBIAR NS/DESTINO; mostrado en [02] VER DATOS.
- **Backfill automatico**: las VPS que ya tienen v7.76 (sin APPS_NS) reciben
  `APPS_NS = APPS_DOMAIN` y el unit pasa a usar `${APPS_NS}` sin cambiar nada
  efectivo (arranca igual que venia). Migracion de una sola vez.

## Alcance
- Solo cambia `Modulos/n3n3_slowdns`. El binario del motor es el mismo de v7.76
  (SHA 66a158949de3a5...818803), no se recompila ni se vuelve a subir.
- HTTP Custom (la parte [01] del SlowDNS nuevo) no se toca.
- El candado anti-copia sigue pendiente para una version posterior.
