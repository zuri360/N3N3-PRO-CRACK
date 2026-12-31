# N3N3-1A-PR0 v6.53 — Puerto activo de CheckUser en Modo de Conexión

- Cambio limitado a la fila `[15] MENU CHECKUSER` del menú Modo de Conexión.
- Muestra `PORT: ...` usando solamente sockets TCP que están escuchando realmente.
- Detecta App Personalizada, Dominio-Panel, 4G, GLTunnel, principal y PanelWEB2 Compatible.
- Reconoce servicios Python por su PID aunque `ss` muestre el proceso como `python3`.
- Si no hay un puerto activo muestra `PORT: --`.
- No se modificó la instalación, activación ni funcionamiento de ningún CheckUser.
