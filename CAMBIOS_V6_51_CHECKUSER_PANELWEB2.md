# N3N3-1A-PR0 v6.51 — CheckUser PanelWEB2 compatible

## Nuevo
- Opción `[06] CHECKUSER PANELWEB2 COMPATIBLE` dentro de `MENÚ CHECKUSER`.
- Servicio propio `n3n3-checkuser-panelweb2.service`, escuchando en `0.0.0.0:2052`.
- Endpoint compatible con la APK DTunnel/PanelWEB2:
  - `/count`
  - `/details/USUARIO`
  - `/check/USUARIO?deviceId=ID`
- Respuesta con los campos exactos que lee la APK:
  - `username`
  - `count_connections`
  - `limit_connections`
  - `expiration_date`
  - `expiration_days`

## Reparación
- Detiene servicios CheckUser anteriores que compiten por el puerto 2052.
- Abre el puerto TCP en UFW/iptables.
- Comprueba listener real y prueba local `/count` antes de informar éxito.
- Conserva y restaura el servicio durante actualizaciones del N3N3.
