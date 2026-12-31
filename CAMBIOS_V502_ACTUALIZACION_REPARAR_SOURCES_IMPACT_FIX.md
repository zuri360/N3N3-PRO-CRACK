# V-5.02 - ACTUALIZACION: REPARAR SOURCES + IMPACT FIX

- Se movió REPARAR SOURCES / APT desde [22] OPTIMIZAR VPS / MAS OPCIONES hacia [23] ACTUALIZAR / MANAGER.
- [22] queda sin duplicar la opción: se reacomodó la numeración.
- [23] ahora muestra [05] REPARAR SOURCES / APT.
- [04] VERIFICAR IMPACTO ya no depende solamente de /bin/n3n3_update_impact_check.
- Se agregó autofix embebido: si falta el módulo, lo reinstala y ejecuta.
- Install/list fuerza copia de módulos críticos para evitar que /bin quede viejo.
- No se tocaron usuarios, bots, backups, HWID/TOKEN, CheckUser, redirección ni lógica de tráfico.
