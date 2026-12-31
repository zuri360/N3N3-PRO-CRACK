# N3N3-1A-PR0 v6.52 — CheckUser dominio con puerto elegible y PanelWEB2

- Se modificó únicamente el menú y los módulos relacionados con CheckUser.
- La opción `[02] CHECKUSER CON DOMINIO-PANEL NUEVO` ahora permite elegir el puerto HTTPS público entre 1024 y 65535.
- El CheckUser no queda escuchando en el puerto 80. El puerto 80 solo puede usarse temporalmente por Let's Encrypt para emitir un certificado nuevo mediante HTTP-01.
- Si el certificado del dominio ya existe, no necesita usar el puerto 80 durante la reinstalación/reparación.
- La opción `[02]` ahora expone los endpoints compatibles con PanelWEB2:
  - `/count`
  - `/check/USUARIO?deviceId=ID`
- La respuesta incluye los campos exactos esperados por la APK:
  - `username`
  - `count_connections`
  - `limit_connections`
  - `expiration_date`
  - `expiration_days`
- Se conserva la comprobación anterior por usuario y contraseña para compatibilidad.
- La URL que se debe guardar en PanelWEB2 es `https://DOMINIO-DE-LA-VPS:PUERTO-ELEGIDO`.
- La opción `[06] CHECKUSER PANELWEB2 COMPATIBLE` ahora usa el mismo color amarillo que las demás opciones del menú.
- Se actualizó también la copia integrada de reparación dentro de `menu_checkuser`, para evitar que una reparación restaure la versión anterior.
