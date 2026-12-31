# N3N3-IA-PRO v6.60 — HWID largo HTTP Custom

Cambio puntual en `Modulos/usuarios_token_hwid`.

- La misma opción **CREAR CUENTA HWID** acepta HWID clásico y HWID largo.
- HWID: 3 a 128 caracteres seguros (`A-Z`, `a-z`, números, `.`, `_`, `-`).
- Hasta 32 caracteres conserva el flujo anterior.
- Para HWID >32, primero intenta `useradd` normal.
- En Debian/Ubuntu antiguos donde `useradd` limita el login a 32 caracteres, usa un modo compatible: crea una cuenta temporal corta y conserva el HWID exacto en `/etc/passwd` y `/etc/shadow`.
- No trunca ni hashea el HWID que usa HTTP Custom: login y contraseña siguen siendo el HWID exacto.
- El modo compatible no cambia SSH, Dropbear, puertos, PAM, usuarios SSH comunes, TOKEN, GB, backups ni bots.
- Renovación mantiene un fallback de expiración para cuentas largas si `chage` antiguo no las procesa.

Marcador de impacto: `N3N3_HWID_LONG_HTTP_CUSTOM_V660`.
