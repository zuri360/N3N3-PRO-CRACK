# N3N3-IA-PRO v7.72 — SlowDNS para apps

Las apps que generan los paneles (motor DTunnel) traen el cliente DNSTT clásico.
El SlowDNS nuevo de v7.71 solo acepta HTTP Custom y corta esas conexiones
("HC release authentication failed"). Esta versión suma un segundo servidor para
las apps, sin tocar el SlowDNS nuevo.

MODO DE CONEXION → [08] SLOWDNS → **[09] SLOWDNS PARA APPS (DTunnel)**:
instalar/reinstalar, ver datos y Public Key, cambiar NS o puerto destino,
reiniciar, detener, iniciar, ver logs y desinstalar.

- Servidor DNSTT clásico oficial (dnstt v1.20241021.0, estático) en
  `IA_N3N3/slowdns/n3n3-dnstt-apps-linux-amd64`, verificado por SHA-256 fijo.
  Se obtiene del paquete local, del Manager o de RAW. Solo amd64.
- Usa OTRO dominio NS (ej. `nsapp.tudominio.com`) apuntando al mismo registro A.
  Tiene su propia clave (`/etc/N3N3/slowdns-apps/server.pub`).
- Comparte el UDP 53 con el SlowDNS nuevo: las consultas del NS de apps se desvían
  al puerto interno (5301) por iptables, filtrando por el nombre; el resto sigue
  igual al SlowDNS nuevo, con su NOTRACK. Una guardia vuelve a poner la regla
  primero cuando el SlowDNS nuevo se reinicia.
- Servicios systemd `slowdns-apps` y `slowdns-apps-route`. Rechaza un NS de apps
  igual o contenido en el NS del SlowDNS nuevo.
- La migración del SlowDNS viejo ignora las reglas de apps.
- El instalador oficial del SlowDNS nuevo no cambia (mismo SHA-256).
- La fila SLOWDNS del MODO DE CONEXION muestra `+APPS` cuando está activo.

En los paneles: modo **SSH_SLOWDNS** (se entrega a la app como SSH_DNSTT) con NS,
Clave pública y DNS Auto. Funciona en apps Premium y Compatibilidad Extendida;
la base Lite no trae DNSTT.

Pruebas: laboratorio con systemd real, 21 de 21 (instalación de ambos, app por el
NS de apps hasta el SSH, mayúsculas mezcladas, consultas del NS nuevo intactas,
reinicio y reinstalación del nuevo, cambio de NS rechazado, desinstalación sin
tocar el nuevo, clave conservada).

No se modificaron licencias, firmas, otros protocolos ni el resto de los menús.
