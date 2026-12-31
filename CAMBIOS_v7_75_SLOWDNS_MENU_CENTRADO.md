# Core v7.75 — SlowDNS con menú centrado (estilo del menú principal)

Cambia **solo la estética del menú** del módulo `n3n3_slowdns`. No toca ninguna
lógica de instalación, servicio, claves, vigía ni SlowDNS para apps.

## Qué cambia
- El encabezado (`n3_header`) ahora muestra el **título centrado con degradado**
  `─────█▓▒░ TÍTULO ░▒▓█─────`, igual que el **menú principal** del core.
- Antes el título iba pegado a la izquierda (`SLOWDNS - N3N3-1A-PR0`).
- Se respeta el marco, los colores (azul), el dot de estado `◉`, el prompt
  `╚══» INFORME UNA OPCION ❯` y la pausa — todo el estilo del core queda igual.

## Cómo está hecho (robusto)
- `n3_header` **mide el ancho real de `line_text`** (sea el del runtime `n3n3_ui`
  o el fallback del módulo) y centra el degradado a ese ancho, así nunca
  desalinea el marco en PC ni en celular.
- Si el título no entra (ancho muy chico), cae al título a la izquierda de antes.
- Marcador de impacto: `N3N3_SLOWDNS_MENU_CENTRADO_V775`.

## Archivos
- `modules/n3n3_slowdns` — único archivo operativo que cambia (solo `n3_header`
  y dos helpers nuevos `_sd_inner`/`rep`; el resto es idéntico a v7.74).

## Publicación (tus manos, igual que v7.72–v7.74)
- `cambios.json` lleva `version: 7.75`. El campo **`base_manifest_sha256` queda
  vacío**: lo completa tu proceso de publicación del Manager al **recalcular el
  manifest del estado actual del core y firmar** el release con tu clave privada
  (KID `n3n3-production-2026-10`). Yo no tengo la clave acá, así que no puedo
  firmar ni fijar ese hash — es el mismo paso final que hiciste con v7.74.
