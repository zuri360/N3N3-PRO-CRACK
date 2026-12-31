# N3N3-IA-PRO v6.55 — Copias automáticas y clonación de VPS

## Cambios agregados

- Nueva opción `[22] Copias automáticas / MEGA` dentro de Backup y restauración.
- Alcances disponibles: copia completa, todos los usuarios, SSH común, usuarios por GB, TOKEN o HWID.
- Frecuencias: diaria, semanal, cada 15 días o cada 30 días.
- Retención configurable: todas, solo la última, últimas 3 o últimas 5.
- Cifrado AES-256-CBC con PBKDF2 y verificación SHA-256.
- Conexión a MEGA mediante rclone, compatible con acceso inicial con doble factor.
- Aviso o adjunto por correo usando la configuración SMTP ya existente en N3N3.
- Nueva opción `[23] Clonar VPS completa`.
- Genera un ejecutable `.run` cifrado y autocontenido para una VPS Ubuntu/Debian nueva.
- Incluye script, configuraciones, usuarios SSH/GB/TOKEN/HWID, claves visibles, límites, consumos, puertos, cron, firewall y servicios activos relacionados.
- La restauración crea un respaldo previo, valida SHA-256, regenera las claves SSH propias de la VPS nueva y adapta la IP en configuraciones de texto conocidas.

## Compatibilidad y seguridad

- No se modificó la lógica de CheckUser, bots, tráfico, conexiones, licencias ni creación normal de usuarios.
- Se conservaron las opciones anteriores del menú de backups, incluida la restauración Rufus.
- Las claves privadas SSH no se incluyen. El clon cifrado puede conservar la configuración root-only de MEGA y la clave de copias para que la automatización siga funcionando en la VPS nueva.
