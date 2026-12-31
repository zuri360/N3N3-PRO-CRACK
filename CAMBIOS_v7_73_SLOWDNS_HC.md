# N3N3 Core v7.73 — SlowDNS

- Corrige "Instalador SlowDNS alterado: no se usa" al instalar el SlowDNS nuevo
  para HTTP Custom (menú 19 → 08 → 01). El runtime protegido reescribía una
  variable de bash dentro del instalador oficial embebido; ahora se restaura al
  escribirlo y queda idéntico al original (sha256 544056744ece…).
- Inicio automático: los dos SlowDNS quedan habilitados al arrancar la VPS y un
  vigía (n3n3-slowdns-vigia.timer, a los 40 s del arranque y después cada 1 min)
  los levanta si se caen, repone las reglas NOTRACK si un firewall o
  iptables-restore las borra, y permite UDP 53 si el firewall corta la entrada
  (antes del bloqueo final, sin saltear bloqueos por IP).
  "[05] DETENER" pausa el vigía hasta el próximo reinicio.
  Se activa al instalar y, en instalaciones existentes, al entrar al menú SlowDNS.
- El menú principal muestra en SERVICIOS ACTIVOS "SlowDNS ✔" (HTTP Custom) y
  "SlowDNS-Apps ✔" (apps de los paneles) cuando están corriendo.
- El NS de HTTP Custom tiene que ser distinto del NS de apps.
