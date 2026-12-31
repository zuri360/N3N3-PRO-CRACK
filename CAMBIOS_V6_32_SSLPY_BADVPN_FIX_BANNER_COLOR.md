# v6.32 — Nueva opción SSL+PY, fix BADVPN, color en banners

## 1) Fix: [13]/[14] BADVPN no mostraba el puerto activo
`mc19_badvpn_info()` buscaba el puerto con `ss -lunp` (filtro UDP), pero
`badvpn-udpgw` escucha por TCP (es un gateway TCP->UDP). Por eso siempre
mostraba "PORT: --". Ahora revisa TCP primero, con respaldo por
`pgrep -af` (parseando `--listen-addr`) y por el archivo de config real
(`/etc/default/sshplus-badvpn`, no el viejo `/etc/default/badvpn-udpgw`).
Probado con `ss`/`pgrep` simulados: detecta el puerto correctamente.

## 2) Color en el banner de MINI BANNER PYDIRECT ([13] WEBSOCKET/REDIR. PY → [03])
Se puede elegir color para la frase (antes solo se podía cambiar el texto).
Colores: sin color, amarillo, verde, rojo, cyan, azul, blanco, magenta.
Compatible con banners ya guardados sin color. Probado: agregar color,
cambiar color, quitar color — los 3 casos liberan/leen bien.

## 3) Nueva opción [12] SSL+PY (arriba de WEBSOCKET/REDIR. PY, que pasó a [13])
Basada en el script que pasaste (ubuntu22.sh), adaptada para Ubuntu 20/22/24
y Debian 9/10/11 (el original solo soportaba Ubuntu). Combina:
- **stunnel** (terminación SSL) + **proxy Python WS** (mismo motor probado
  de PDirect.py), puertos configurables (no fijo en 443→80).
- Config rápida (443→80→SSH:22) o personalizada (cualquier puerto SSL,
  cualquier puerto interno, cualquier destino).
- Banner propio de hasta 20 caracteres, con color (mismo sistema que el
  punto 2, pero independiente — no comparte banner con WEBSOCKET/REDIR.PY).
- Autostart al reiniciar la VPS (toggle).
- Aparece en SERVICIOS ACTIVOS del menú principal como "SSL+PY ✔" cuando
  está activo, y en MODO CONEXION muestra "443 AL 80" (formato igual a
  WEBSOCKET/REDIR. PY).
- Se sacó toda referencia/propaganda de terceros del script original
  ("Elnene+Premium", "Navegacion_ilimitada", branding genérico) — banner
  por defecto "El Nene 2025", igual que el resto del panel.
- **Convive con [06] SSL TUNNEL sin pisarlo**: usa su propia sección
  `[sslpy]` en `/etc/stunnel/stunnel.conf`, nunca toca la sección `[sshssl]`
  que ya gestiona la opción 6. Probado: agregar, reconfigurar y quitar
  `[sslpy]` deja siempre intacta cualquier otra sección existente.
- Mantiene el estilo visual del panel (line_top/line_title/colores/reseller).

## Bug de regalo encontrado y corregido (afectaba a [13] y a SSL+PY)
La línea `DATE=$(date ...)` en los archivos de configuración guardados no
tenía comillas; al tener un espacio (fecha y hora), rompía el `source`
posterior con un error "command not found" silencioso. Estaba también en
el código original de `redireccion_python`. Corregido en los dos módulos.

## Verificación hecha antes de entregar
- Las 129 entradas de `_mdls` siguen resolviendo a archivos reales en
  `Modulos/` (antes 128, +1 por `sslpy` nuevo).
- 174 archivos bash del repo, sintaxis limpia.
- Render real de las 19 filas de MODO CONEXION: 25 líneas, las 25 con
  exactamente el mismo largo (bordes intactos).
- Dispatch de opciones 0-19 verificado sin duplicados ni huecos.
- Sección `[sslpy]` de stunnel.conf: agregar/reconfigurar/quitar probado
  sin tocar otras secciones existentes.
- Flujo completo `sslpy_start` probado de punta a punta (certificado real
  generado con openssl, unit systemd bien formado, conf guardado y releído
  correctamente).
- Detección de SO probada en Ubuntu 20/22/24, Debian 9/10/11 (soportados) y
  Ubuntu 18.04/CentOS 7 (aviso no bloqueante).
