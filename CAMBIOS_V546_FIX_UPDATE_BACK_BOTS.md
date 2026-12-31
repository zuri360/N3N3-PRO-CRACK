# V-5.47 FIX UPDATE + BACK BOTS

## Corrección actualización pendiente
- Se corrigieron marcas internas viejas que todavía apuntaban a V-5.42 dentro de `attscript`, `menu` y `n3n3_update_impact_check`.
- Se normalizó la versión final a `V-5.47 N3N3-1A-PR0-CODE` en raíz, Modulos, Install y Sistema.
- Se reforzó `n3n3_atts_fix_versions` para no duplicar `N3N3-1A-PR0-CODE` cuando el popup envía la versión completa.
- Se corrigió `Install/list`, que todavía podía escribir V-5.42 luego de forzar actualización.
- Se limpian caches de actualización para evitar que aparezca actualización pendiente después de impactar.

## Corrección volver en bots
- En Telegram y WhatsApp, al entrar a un método desde el hub de métodos, `[00] VOLVER` vuelve al menú anterior de métodos.
- Ya no sale directo al menú principal del script cuando se está dentro de `MENU PRINCIPAL / CONFIGURACION TELEGRAM` o WhatsApp de un método.
- Se aplicó a los 3 métodos:
  - Host + Payload
  - Custom Archivo
  - App Personalizada

## Sin tocar
- No se tocó creación/eliminación de usuarios.
- No se tocó tráfico, mini banner, WebRemote, puertos ni servicios generales.
- No se tocó la lógica comercial compartida de ventas/precios/reventa agregada en V5.44/V5.45.
