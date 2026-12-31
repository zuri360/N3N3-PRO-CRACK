# N3N3-IA-PRO v6.98 — BHTTP Custom EQUILIBRADO + TURBO

El selector HCR queda reducido a los dos perfiles solicitados:

- EQUILIBRADO: `plain`, frame `4000`, poll `5s`, 2048 conexiones,
  32 sesiones y 16 sesiones por IP.
- TURBO: `plain`, frame `2048`, poll `3s`, 8192 conexiones,
  1000 sesiones, 1000 sesiones por IP y estadísticas cada `15s`.

La unidad del perfil TURBO usa `LimitNOFILE=65535` y `MemoryMax=1G`.
EQUILIBRADO conserva `LimitNOFILE=1048576` y sin límite explícito de memoria.
Ambos mantienen autoarranque, `Restart=always` y recuperación sin límite de
intentos.

RAPIDO y ESTABLE fueron retirados del selector. Una VPS que todavía use sus
valores no se modifica durante la actualización: aparece como PERSONALIZADO
hasta seleccionar EQUILIBRADO o TURBO.

El cambio de perfil conserva puerto, destino SSH, certificados y configuración
ajena. Si HCR no queda activo después del cambio, se restauran transporte,
frame, poll, límites, estadísticas y recursos del perfil anterior.

No se modificaron N3BHTTP, Proxy Claro, UDP Gateway, SSH, usuarios, TOKEN/HWID,
licencias, bot, firewall ni otros métodos.
