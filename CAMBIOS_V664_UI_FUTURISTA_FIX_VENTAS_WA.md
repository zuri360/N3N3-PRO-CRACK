# N3N3-IA-PRO v6.64 — UI Futurista + Fixes (sobre base v6.63 BadVPN 7300)

Aplicado sobre la v6.63 real (BadVPN autostart 7300). El módulo BadVPN quedó
INTACTO (md5 idéntico al original). Ningún archivo faltante ni sobrante.

## Fixes reales
- **[23] AUTORIZAR VENTAS con WhatsApp**: bug en `main_menu` (`${__vc##*}` en vez
  de `${__vc##*|}`) dejaba el contador WhatsApp siempre en 0; con ventas
  pendientes solo de WhatsApp la opción [23] nunca aparecía. Corregido.
- **"By El-NeNe-Pro" pegado al borde**: `line_title` ahora deja 1 espacio de
  margen a cada lado, igual que el header. Afecta todos los títulos de submenús.

## Estética futurista / profesional
- **Títulos con degradado**: `╭──── X ────╮` → `────────█▓▒░ X ░▒▓█────────`
  (mismos bloques que las barras RAM/CPU/DISK, probados alineados en Termius).
- **Jerarquía de líneas**: nueva `line_sep` fina `╟────╢` para subgrupos
  (aplicada en OPTIMIZAR VPS: red / sistema / monitoreo); la doble `╠════╣`
  queda para secciones mayores.
- **Prompt futurista global**: `╚═ INFORME UNA OPCION:` → `╚══» INFORME UNA
  OPCION ❯` en menú + 33 módulos (todas las variantes de color). Solo visual.
- **Pausas**: `──» ENTER para volver al menú «──`.

## Simplificación / consistencia
- **BOT/S INTEGRACION** renumerado sin hueco: [01] WHATSAPP, [02] TELEGRAM,
  [03] RESELLER, [04] WEB TOTAL PRO. La tecla 05 sigue como alias legacy.
- **Catálogo del Asistente IA** sincronizado con el menú real ([19]-[23]).
- **Fallback de versión** v1.60 → v6.64.
- Copias raíz re-espejadas desde Modulos solo donde eran idénticas en el
  original; las que diferían a propósito no se tocaron.

## Verificaciones
- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes.
- `menu`==`Modulos/menu`, `n3n3_ia_assistant` raíz==Modulos (md5).
- Modulos/badvpn == original v6.63 (c53f95d6...): DEFAULT_PORT 7300 y
  autostart intactos.
- Render 80 col (5 menús): 204 líneas de caja, 0 desalineadas.
  Render 58 col (móvil): 35 líneas, 0 desalineadas.
- Lista de archivos final == original (0 faltantes, 0 sobrantes, + este MD).
- Versiones v6.64 en attscript, Modulos/attscript, versao, Sistema/versao,
  Modulos/versao, Install/versao, VERSION.

## Detectado pero NO tocado (para decidir a futuro)
- MODO CONEXION: [05] y [13] abren el mismo módulo (`redireccion_python`);
  unificar obligaría a renumerar 14-19 y romper costumbre de clientes.
- Archivos huérfanos en la raíz del repo ("Plus (2)", "README (3).txt", etc.):
  nadie los referencia, pero no se eliminaron por seguridad.

Marcador de impacto: `N3N3_UI_FUTURISTA_FIX_VENTAS_WA_V664`.
