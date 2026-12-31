# N3N3-IA-PRO v6.61 — HWID HTTP Custom 64+ separado

Cambio puntual en `Modulos/usuarios_token_hwid`.

- `[02] CREAR CUENTA HWID CLASICO`: conserva el flujo clásico y acepta 3 a 32 caracteres.
- `[03] CREAR HWID HTTP CUSTOM 64+`: flujo directo para HWID nuevos/largos.
- La opción HTTP Custom acepta 33 a 128 caracteres para cubrir el HWID actual de 64 y futuras variantes.
- El flujo `[03]` pregunta directamente alias/cliente, HWID, días y límite de conexiones; no agrega otro submenú.
- Listar, renovar, eliminar y bloquear/desbloquear siguen usando las mismas bases y fueron renumerados a `[04]..[07]`.
- TOKEN, backup, MEGA, clonación y demás módulos no cambian.
- Los HWID largos siguen guardándose completos en `User-HWID`, `usuarios.db`, `passwd/shadow` y backups existentes.

Marcador de impacto: `N3N3_HWID_HTTP_CUSTOM_64_MENU_V661`.
