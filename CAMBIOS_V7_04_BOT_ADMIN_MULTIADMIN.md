# N3N3-IA-PRO v7.04 — Bot Admin VPS multiadministrador

- `[07] BOT ADMIN VPS` conserva el `BOT_ADMIN_ID` existente como propietario
  principal.
- El propietario puede autorizar hasta 20 administradores secundarios sin
  cambiar de sesión ni compartir su cuenta de Telegram.
- Los administradores autorizados pueden usar las funciones actuales de SSH,
  TOKEN y HWID.
- Solamente el propietario puede agregar o quitar administradores; un
  secundario nunca puede ampliar sus propios permisos.
- Comandos nuevos del bot:
  - `/id`: muestra el ID de Telegram y funciona antes de estar autorizado.
  - `/admin lista`: muestra propietario y secundarios.
  - `/admin agregar ID`: autoriza un ID (solo propietario).
  - `/admin quitar ID`: revoca un ID (solo propietario).
- La consola del Bot Admin incorpora `[06] ADMINISTRADORES` para listar,
  agregar, quitar y consultar la auditoría local.
- La lista queda en `/etc/N3N3/bot_admin_vps_admins.list` con permisos `0600`.
- Las altas y bajas se registran en
  `/var/log/n3n3-bot-admin-vps-actions.log`.
- Los cambios de acceso se aplican al instante y sobreviven reinicios y
  actualizaciones.
- Se mantienen intactos el token del bot, los usuarios, contraseñas, HWID,
  TOKEN, servicios y bots de ventas.

