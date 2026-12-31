# V-2.03 N3N3-1A-PR0-CODE

- Fix de reinstalación con KEY-CODE vieja cacheada en `/etc/N3N3/license.conf`.
- El instalador ahora fuerza validación remota contra el Manager antes de aceptar el caché local.
- Si la KEY guardada fue eliminada/bloqueada/no existe, limpia el caché local y pide una nueva KEY-CODE antes de instalar.
- El error de descarga de `Install/list` ya no se muestra como `KEY INVÁLIDA`; ahora informa que es problema de descarga/proxy/GitHub.
- `N3N3-PRO` ya no marca instalación exitosa si falla el instalador principal `Plus`.
