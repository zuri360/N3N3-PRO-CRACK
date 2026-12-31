# N3N3-IA-PRO v7.00 — Protocolo Claro v1.15 unificado

- Integra el mismo menú y módulo BHTTP Custom que N3N3-CLARO-PRO v1.15.
- El menú completo incluye `[06] ACTUALIZAR MOTOR` y
  `[10] COMPROBAR / ACTUALIZAR PROTOCOLO CLARO`.
- Agrega `/bin/n3n3_claro_actualizador`, exclusivo del contexto integrado.
- `[10]` sincroniza la release verificada; `[06]` instala o repara el motor de
  esa misma versión, evitando mezclar código nuevo con binarios antiguos.
- Descarga únicamente desde el snapshot validado del Manager; nunca recibe el
  token del repositorio privado.
- Exige licencia N3N3 y permiso CLR vigentes antes de aplicar.
- Preserva licencias, HWID, puertos, certificados, perfiles, HCR, configuración
  y estado de los servicios.
- Usa manifiesto SHA-256, lock, staging, backup, rollback y anti-downgrade.
- No instala `license_client.sh`, `menu2`, `update.sh` ni otros archivos N3PC.
