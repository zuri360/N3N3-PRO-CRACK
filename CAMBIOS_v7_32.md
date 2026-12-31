# N3N3 v7.32 · Renglón de usuarios del menú principal sin "?"

Base exacta: N3N3 v7.31 / Manager v3.82. Entrega: N3N3 v7.32 / Manager v3.83.
Backend v5.55, CLARO-PRO v1.18, limitador y lector de sesiones conservados.

## Problema reportado

En el menú principal, el renglón `USUARIOS ONLINE / VENCIDOS / BLOQ / NO AUT. / TOTAL`
mostraba `?` en ONLINE o en NO AUT. y había que dar ENTER para que se recargara.

Causas:
1. **NO AUT. = ?** fijo cuando la VPS nunca usó TOKEN/HWID (no existen
   `/etc/SSHPlus/User-TOKEN` / `User-HWID`) o cuando un usuario conectado no tiene
   límite cargado.
2. **ONLINE = ?** a ratos: si al dibujar el menú una sola cuenta estaba a mitad de
   conexión, todo el renglón quedaba como "sin verificar".

## Cambios (solo presentación del menú principal)

- `n3n3_user_list.py --mode header` (marca `N3N3_HEADER_ALWAYS_NUMERIC_V732`):
  si la primera lectura queda incompleta, reintenta una vez (0,35 s) y luego muestra
  siempre números confirmados. Usuario sin límite / ilimitado = 0 excedentes.
  Bases TOKEN/HWID ausentes ya no generan `?`.
- `menu` → `online_count`: si el lector tarda o falla, muestra la última lectura buena
  (`/run/n3n3/header_counts`); si no hay ninguna, `0|0`. Nunca `?`.
- `menu` → `line_user_status`: etiqueta **NO AUTORIZADOS** completa (en terminales
  angostas se abrevia `NO AUTORIZ.` / `NO AUT`). Cualquier dato no numérico se ve como 0.
- Instalador: `menu` exige la marca V732 (rechaza copias viejas). Informe de impacto
  y actualizador verifican `menu` y `n3n3_user_list.py` con la marca V732.

No cambia: limitador de conexiones, lector `n3n3_sessions.py`, listas de usuarios,
CheckUser, gestión de usuarios, bots, licencias ni el Manager/API.

## Validación

Suite completa (948 pruebas): sin fallas nuevas respecto de v7.31. Pruebas del
encabezado actualizadas al nuevo contrato (siempre número, reintento único, caché de
última lectura, etiqueta NO AUTORIZADOS en 96/70/56/44/30 columnas).
`menu` y `Modulos/menu` idénticos; lista de instalación embebida regenerada en
`open.py`, `script/64/Plus`, `script/arm64/Plus`.
