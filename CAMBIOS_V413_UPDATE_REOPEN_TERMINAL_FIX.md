# V-4.13 - Reapertura estable del menú después de actualizar

- Corrige actualización desde ventana emergente y opción ACTUALIZAR / MANAGER.
- Al finalizar, reatacha el panel a /dev/tty y abre el menú nuevo de forma interactiva.
- Limpia locks viejos de Auto Menu para que al reconectar no quede cargado sin abrir menú.
- Repara/preserva el hook de Auto Menu si estaba activo antes de actualizar.
- No modifica usuarios, licencias, backups, BadVPN, herramientas ni mantenimiento.
