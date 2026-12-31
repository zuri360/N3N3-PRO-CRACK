# N3N3-IA-PRO v7.71 — SlowDNS nuevo

MODO DE CONEXION → **[08] SLOWDNS** abre el gestor nuevo `n3n3_slowdns` con el estilo del script:
instalar/reinstalar, ver datos y Public Key, cambiar dominio NS o puerto destino, reiniciar,
detener, iniciar, ver logs y desinstalar.

- Servidor SlowDNS con tipos TXT, NULL, ST, FT, RX, VX, TU, HC, BX, LC, BO, KO, TA y RU.
- Binario `IA_N3N3/slowdns/slowdns-linux-amd64` verificado por SHA-256 fijo en el módulo; se
  obtiene del paquete local, del Manager o de RAW. Solo amd64: en otras arquitecturas avisa y no instala.
- El instalador oficial queda en `/etc/N3N3/slowdns` junto a la configuración y las claves
  (`server.key`, `server.pub`). Servicio systemd `slowdns`.
- Escucha en UDP 53 de la IP principal de la VPS. No apaga systemd-resolved ni reescribe
  `/etc/resolv.conf`.
- Si detecta un SlowDNS/DNSTT viejo (servicios, procesos o reglas NAT que desvían el 53), pide
  confirmación, guarda un respaldo y lo detiene.
- Desinstalar conserva las claves salvo que se pida borrarlas, para que la Public Key no cambie.
- El estado de [08] usa el servicio real y muestra el dominio NS.

No se modificaron licencias, firmas, otros protocolos ni el resto de los menús.
