# v6.31 — Limpieza de archivos huérfanos duplicados

## Qué se eliminó (13 archivos), todos confirmados sin ninguna referencia activa
en el menú, submenús, attscript ni Install/list, y NO listados en `_mdls`
(nunca se instalan a `/bin/`):

- `key` (era una copia del binario badvpn-udpgw bajo un nombre sin sentido)
- `stunnel` (copia de EasyRSA-3.0.1.tgz)
- `squid3`, `list`, `udp`, `badvpn.sh`, `badvpn-udpgw` (raíz),
  `ShellBot.sh` (raíz), `sshd_config` (raíz)
- Carpeta `badvpn/` completa (antcrashvpn.sh, badvpn.sh, udp, badvpn-udpgw) —
  nunca se referencia como carpeta en ningún lado; son copias sueltas
  duplicadas de archivos que ya se instalan correctamente desde `Modulos/`.

## Lo que NO se tocó (a propósito)
- `udp_agn` — el archivo real usado por [19] MODO CONEXION / CHECKUSER →
  METODO UDP AGN. No tiene relación con el "udp" eliminado.
- Todo lo de `Modulos/`, `Sistema/`, `Install/` — intacto.
- Los 4 Python (open.py/proxy.py/PDirect.py/wsproxy.py) — el menú los trata
  como intercambiables a propósito, no se tocaron.
- `instsqd`/`tcptweaker.sh` — problema de CONTENIDO (no de archivo duplicado
  sin uso), pendiente, requiere el contenido original real de "TCP Tweaker"
  que no está en este bundle.

## Verificación hecha antes de entregar
- Conteo de archivos: 499 → 486 (exactamente los 13 esperados).
- Los 128 archivos que pide `_mdls` siguen existiendo en `Modulos/`: confirmado.
- Los 63 módulos que el menú invoca directamente siguen existiendo: confirmado.
- Sin patrones de comodín (`*.sh`, etc.) que pudieran referenciar lo borrado.
- `bash -n` sin errores en menu, attscript, Install/list, N3N3-PRO y todos los
  archivos donde se subió la versión.
