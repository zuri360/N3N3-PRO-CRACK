# V-5.44 QA FUNCIONES SENSIBLES - N3N3-1A-PR0-CODE

Revisión preventiva antes de subir a GitHub.

## Controlado
- Actualizaciones y popup de nueva versión.
- Autoimpacto / verificador de módulos reales en /bin.
- Usuarios por Gigas.
- Quota Check.
- Mini Banner Custom Pro sincronizado con tráfico por usuario.
- Tráfico real por usuario.
- Banner MJS / conexión.

## Ajuste preventivo aplicado
- Crear usuario por Gigas ahora garantiza la existencia de `/etc/SSHPlus/trafico_usuarios.db` y registra el usuario con consumo `0|0` desde la creación.
- Esto mantiene sincronizados cuota GB, Mini Banner Custom Pro y tráfico por usuario aunque el escaneo todavía no haya creado la base.

## Refuerzo del verificador de impacto
Se agregaron al control crítico:
- `attscript`
- `gestion_gb`
- `criarusuario_gb`
- `lista_gb`
- `renovar_gb`
- `quota_check`

No se modificó lógica de usuarios normales, bots, pagos, puertos, WebRemote ni servicios.
