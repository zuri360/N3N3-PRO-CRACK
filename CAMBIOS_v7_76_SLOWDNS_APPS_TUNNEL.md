# N3N3 Core v7.76 — SlowDNS para apps con motor propio N3N3-Tunnel

La parte [09] SLOWDNS PARA APPS pasa del DNSTT clasico al motor propio N3N3-Tunnel
(14 modos + Automatico, base dnstt CC0), perfil unico Super Max. HTTP Custom intacto.

## Que cambia
- Binario de apps: n3n3-tunnel-server (amd64), SHA 66a158949de3a5…818803 (el MISMO que
  ya corre en produccion; compatible con las apps instaladas, cliente dnstt clasico).
- ExecStart Super Max: -record-types null,txt,ft,rx,vx,hc,bx,lc,tu -mtu 1472 -window 4096
  -window-up 2048 -response-delay 200ms -ns-name <NS>.
- El reparto slowdns-apps-route ya NO lleva BindsTo/PartOf de slowdns-apps.service
  (si no, al reiniciar apps se borraban las reglas y las consultas volvian al HTTP Custom).
- Las apps ya instaladas siguen conectando (motor compatible hacia atras, probado).

## Firma (proxima version)
- El binario firmado (candado anti-copia) y la emision de permisos por el Manager
  llegan en la version siguiente, sin interrumpir lo que quede corriendo.

## Rollback
- Motor anterior n3n3-dnstt-apps (SHA 8edc6b912eeb…) queda disponible como rollback.

Marcador: N3N3_SLOWDNS_APPS_TUNNEL_V776.
