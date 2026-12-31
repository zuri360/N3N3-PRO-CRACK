# N3N3-IA-PRO v6.67 — Fix zoom en celular (Termius)

## Problema
Al hacer zoom en Termius (pantalla angosta) las opciones se juntaban, se
cortaban a la mitad ("+ AUTOSTART" quedaba "+ AUTO") y quedaban mezcladas:
algunas filas en 2 columnas y otras en 1, en desorden.

Causa: `line_two` decidia el formato FILA POR FILA, con un ancho de columna
"pegajoso" (`_L2_CELL`) que se arrastraba entre filas.

## Solucion
`line_two` ahora junta las filas del bloque y decide el formato para TODO
el bloque junto:
- Si entran las dos columnas -> 2 columnas, igual que siempre.
- Si NO entran -> pasan TODAS a 1 columna, en ORDEN CORRECTO de numeracion.
- Nunca corta texto ni mezcla filas de 1 y 2 columnas.
- `[00]` siempre queda al final.

Detecta automaticamente el tipo de menu:
- Por COLUMNAS (BadVPN, Token/HWID: 01,02,03 izq / 04,05,06 der)
- Por FILAS (Mantenimiento: 01,02 / 03,09)
y usa el orden que corresponde en cada caso.

Aplicado en las dos implementaciones de UI del proyecto:
- `menu` (y `Modulos/menu`): funciones propias del script principal.
- `n3n3_ui` (y `Modulos/n3n3_ui`): usado por los 39 modulos.

## Verificaciones
- Probado a 80, 70, 60, 50 y 44 columnas.
- A 80 columnas el render es IDENTICO al anterior (comparado en 8 modulos:
  badvpn, mantenimiento, usuarios_token_hwid, optimizar_vps, gestion_gb,
  blockuser, trafico_usuarios, reseller). Sin cambios visuales en PC.
- Orden verificado en menu principal, BadVPN, Mantenimiento, Token/HWID
  y Optimizar VPS a 50 columnas.
- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes.
- `menu` == `Modulos/menu`, `n3n3_ui` == `Modulos/n3n3_ui`.
- Sin archivos faltantes ni sobrantes.

## Archivos modificados (11)
menu, Modulos/menu, n3n3_ui, Modulos/n3n3_ui, attscript, Modulos/attscript,
VERSION, versao, Sistema/versao, Modulos/versao, Install/versao.

Marcador de impacto: `N3N3_FIX_ZOOM_LINE_TWO_RESPONSIVO_V667`.
