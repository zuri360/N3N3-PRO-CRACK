# N3N3-IA-PRO v6.90 — PUERTOS ACTIVOS

- Corregida la opción `[15] PUERTOS ACTIVOS` para interpretar la salida real de `ss`.
- Normaliza el protocolo TCP/UDP antes de leer las columnas `ESTADO`, `LOCAL` y `PROCESO`.
- Conserva visibles los puertos TCP en escucha y los UDP fijos.
- Mantiene ocultos únicamente los sockets UDP temporales de `badvpn-udpgw`.
- Si `ss` existe pero no devuelve datos utilizables, intenta automáticamente con `netstat`.
- No abre, cierra, reinicia ni modifica servicios.
