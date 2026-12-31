# V5.57 - Instalador oculto con fallback embebido seguro

- Mantiene ventana emergente de actualización.
- Mantiene uso del instalador oficial oculto para actualizar.
- No elimina verificador de impacto ni forzar sincronización.
- Corrige bloqueo cuando `/dl/Install/list` no responde: el instalador Plus usa una lista embebida segura incluida dentro del propio instalador.
- GitHub queda como fuente principal cuando responde; Manager queda como respaldo.
- No toca usuarios, bots, licencias, pagos, tráfico, backups ni servicios.
