# v6.40 — SERVICIOS ACTIVOS ahora hace salto de línea real (no corta el recuadro)

## Problema
Con muchos servicios activos a la vez, la línea de "SERVICIOS ACTIVOS"
superaba el ancho del recuadro y el texto se salía/desalineaba en vez de
pasar a un renglón nuevo dentro del cuadro.

## Fix
- "SERVICIOS ACTIVOS:" y la lista ahora van en el mismo renglón (antes
  eran dos líneas separadas).
- Cuando el contenido no entra, pasa al renglón siguiente DENTRO del
  recuadro, justo antes de tocar el borde -- nunca corta un nombre de
  servicio a la mitad (cada "SSH ✔", "MONIT TRAF 2Min (✔)", etc. se trata
  como una unidad completa, nunca se parte en dos renglones).
- Funciona para cualquier cantidad de servicios activos y cualquier ancho
  de pantalla (probado en compacto/celular, ancho normal y ultra-mini).

## Verificación
Probado con el ejemplo exacto que mandó el usuario (8 servicios activos a
la vez) en tres anchos distintos (62, 76, 104 columnas): en los tres casos
el recuadro queda con bordes intactos, el contenido pasa de renglón antes
de tocar el borde, y ningún nombre de servicio queda partido a la mitad.
También probado el caso sin servicios activos (mensaje simple, sin
romperse).
