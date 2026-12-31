# N3N3-IA-PRO v6.93 — Compatibilidad de clave TOKEN de 4 dígitos

- La clave única/madre de TOKEN acepta ahora un PIN numérico exacto de 4 dígitos para aplicaciones antiguas.
- El formato existente de 6 a 64 caracteres se conserva sin cambios.
- Siguen permitidos letras, números y los caracteres `. _ - @ #` en el formato normal.
- No se admiten claves alfanuméricas de 4 caracteres ni claves de 5 caracteres.
- No se modifican cuentas existentes, contraseñas actuales, HWID, SSH común, bots, licencias ni Protocolo Claro.
- Marcador de impacto: `N3N3_TOKEN_PIN4_COMPAT_V693`.

Ejemplos:

- `A1b2`: válido por compatibilidad con app antigua.
- `MiClave-26`: válido por la regla normal existente.
- `12a4`, `abcd`, `12345`: inválidos.
