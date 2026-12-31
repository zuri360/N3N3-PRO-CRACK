# V-4.91 - ACTUALIZAR SIST OP

- Se agregó dentro de [23] ACTUALIZAR / MANAGER la opción [03] ACTUALIZAR SIST OP.
- La función revisa Ubuntu/Debian, repara DPKG/APT, corrige dependencias rotas, verifica repositorios, instala actualizaciones limpias y limpia paquetes/caché.
- La ejecución es silenciosa y muestra barra verde profesional con porcentaje.
- El detalle técnico se guarda en /var/log/n3n3-ia-pro/update_sist_op_FECHA.log.
- No toca usuarios, bots, tráfico, backups, HWID/TOKEN, CheckUser, redirección de puertos ni Manager.
