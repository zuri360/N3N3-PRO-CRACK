# V-1.13 ElNeNe - Monitor de tráfico por usuario

Cambios:

- Se agrega `trafico_usuarios`.
- Nueva opción en Gestión de usuarios: `[12] TRAFICO POR USUARIO`.
- Escaneo manual y automático configurable por minutos.
- Exportación CSV en `/root/SSHPLUS_BACKUPS`.
- El total del monitor se sincroniza con el contador global `RED DOWN/UP`.
- Si no hay usuario online detectado, el consumo se asigna a `SISTEMA` para no perder diferencia y mantener el total igual al global.
- Se agrega el módulo a `Install/list` y a los módulos críticos del actualizador.
