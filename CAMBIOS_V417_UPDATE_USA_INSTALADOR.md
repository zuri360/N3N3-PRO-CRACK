# V-4.17 - Actualización usando instalador Manager

Cambio puntual:
- La ventana emergente de actualización ahora ejecuta el instalador N3N3-PRO servido por el Manager.
- La opción ACTUALIZAR / MANAGER > ACTUALIZAR GITHUB también usa el instalador N3N3-PRO del Manager.
- Ya no usa el actualizador in-place con parches internos para evitar sesiones colgadas al salir y volver a entrar.
- Descarga el instalador desde: /dl/N3N3-PRO?ts=...
- Usa la URL Manager guardada en /etc/N3N3/license_client.conf o /etc/N3N3/license.conf.
- Si ya existe licencia validada, el instalador no debería pedir KEY-CODE.

No se tocaron usuarios, backups, BadVPN, CheckUser, licencias ni menú principal.
