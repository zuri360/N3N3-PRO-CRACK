# N3N3-IA-PRO v6.57 - Nombre de cliente/VPS en copias y MEGA

- Nueva opción `[12] Nombre cliente / VPS` dentro de Copias automáticas y nube.
- El nombre configurado se agrega al archivo `.n3n3bak`, al reporte y al asunto del correo.
- En MEGA se crea una carpeta propia por cliente/VPS dentro de `N3N3-IA-PRO/Backups`.
- La retención remota se aplica solamente dentro de la carpeta de ese cliente, evitando mezclar copias de distintas VPS.
- Los nombres con espacios o acentos se normalizan de forma segura para archivos y MEGA.
- Si no se configura un nombre, se conserva el comportamiento anterior y se utiliza el hostname.
- No se modificaron usuarios, claves, CheckUser, bots, red, puertos ni clonación de VPS.
