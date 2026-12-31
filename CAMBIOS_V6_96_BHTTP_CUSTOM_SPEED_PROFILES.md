# N3N3-IA-PRO v6.96 — perfiles de velocidad BHTTP Custom

- Se agrega `PERFIL DE VELOCIDAD` dentro de BHTTP Custom.
- `COMPATIBLE` conserva exactamente el comportamiento anterior: frame 6144,
  2048 conexiones, 32 sesiones y 16 sesiones por IP.
- `EQUILIBRADO` es el recomendado: frame 16384, 4096 conexiones, 64 sesiones
  y 32 sesiones por IP.
- `RAPIDO` conserva el frame máximo HCR de 16384 y amplía la capacidad a
  8192 conexiones, 128 sesiones y 64 sesiones por IP.
- La configuración se guarda atómicamente y, si el servicio no queda estable,
  se restaura el perfil anterior.
- Al aplicar un perfil solo se reinicia `n3n3-bhttp-custom.service` si ya estaba
  activo. N3BHTTP, Proxy Claro, UDP Gateway, SSH, usuarios y puertos no cambian.

El aumento real de Mbps depende de la red móvil, la VPS, la aplicación y la
configuración del operador. Debe medirse con una sesión Android/VPS real.
