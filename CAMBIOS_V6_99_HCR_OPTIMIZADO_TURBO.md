# N3N3-IA-PRO v6.99 — HCR OPTIMIZADO + TURBO

El selector BHTTP Custom conserva solamente dos perfiles:

- OPTIMIZADO: `plain`, frame `4000`, poll `3s`, 8192 conexiones,
  512 sesiones y 256 sesiones por IP. Mantiene `LimitNOFILE=1048576`,
  estadísticas desactivadas y sin `MemoryMax` explícito.
- TURBO: conserva `plain`, frame `2048`, poll `3s`, 8192 conexiones,
  1000 sesiones, 1000 por IP, estadísticas cada 15 segundos,
  `LimitNOFILE=65535` y `MemoryMax=1G`.

OPTIMIZADO combina el frame que mejor descarga obtuvo en la prueba de campo
con la espera corta de TURBO y más capacidad para usuarios detrás de CGNAT.
El resultado real en Mbps debe validarse en la misma VPS y red Claro.

La actualización no cambia ni reinicia un servicio HCR activo. El perfil
EQUILIBRADO anterior se conserva con todos sus valores hasta que el
administrador elija expresamente OPTIMIZADO o TURBO.

También se unificó la marca de impacto del módulo en
`N3N3_BHTTP_CUSTOM_OPTIMIZED_TURBO_V699`. No se modificaron el binario HCR,
puertos, SSH, N3BHTTP, Proxy Claro, UDPGW, licencias, usuarios ni firewall.
