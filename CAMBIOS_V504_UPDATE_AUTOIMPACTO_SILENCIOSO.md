# V-5.04 - UPDATE AUTOIMPACTO SILENCIOSO

- La actualización ya no debe requerir reparación manual como caso normal.
- Después de ejecutar el instalador oficial, el actualizador verifica silenciosamente si los módulos nuevos impactaron en /bin.
- Si detecta módulos viejos o faltantes, dispara solo el autoimpacto silencioso.
- El cliente lo ve cubierto dentro de la misma barra/pantalla de actualización.
- El autoimpacto intenta sincronizar desde Manager/GitHub y copia módulos críticos:
  menu, attscript, banner, limitador_velocidad, n3n3_update_impact_check, update_sist_op, n3n3_telegram_ssh_bot y optimizar_vps.
- El verificador manual queda disponible, pero pasa a ser excepcional.
- No se tocaron usuarios, bots, backups, HWID/TOKEN, CheckUser, redirección ni lógica de tráfico.
