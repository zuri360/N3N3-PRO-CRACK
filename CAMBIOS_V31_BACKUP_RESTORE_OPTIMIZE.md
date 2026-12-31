# V-3.1 - Backup/Restauración unificado + Optimizar VPS en español

Cambios aplicados:

- Menú principal: se unificaron las opciones de backup y restauración en una sola opción:
  - [09] BACKUP Y RESTAURACION
- Las subopciones existentes siguen dentro de `Modulos/userbackup`.
- Se tradujo y mejoró `Modulos/otimizar`:
  - actualización de paquetes
  - corrección de dependencias
  - limpieza de paquetes/caché
  - limpieza de temporales y logs antiguos
  - liberación de caché RAM y reinicio de SWAP
  - mensajes en español

No se tocaron licencias, creación de usuarios, tráfico GB, backups internos ni lógica de actualización.
