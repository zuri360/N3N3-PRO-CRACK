# N3N3-IA-PRO v7.01 — Saneamiento compatible

- BotPro obtiene su token únicamente del entorno o de
  `/etc/N3N3/botpro.env`, archivo local de root con permisos 0600.
- Se retiró la clave TOKEN de fábrica. En actualizaciones, `Install/list`
  conserva la clave legacy en `/etc/N3N3/token.conf` antes de sustituir el
  módulo; las instalaciones nuevas comienzan sin clave predefinida.
- La clave madre TOKEN admite de 4 a 64 caracteres del conjunto
  `A-Z a-z 0-9 . _ @ # -`.
- El bot SSH clásico genera contraseñas de prueba aleatorias y mantiene el
  mismo formato de entrega al cliente.
- Se retiraron del paquete los certificado/clave TLS compartidos. El módulo
  legacy preserva el certificado local existente o genera uno nuevo en la VPS.
- El importador ADMRufu ya no incorpora la contraseña de backups heredados:
  la solicita al importar o la toma de una variable/configuración local 0600.
- Se retiraron marcadores legacy sin uso que tenían nombres de claves o scripts.
- Se eliminó un ejecutable ELF heredado, corrupto y no referenciado.
- Se retiraron copias de BadVPN ocultas con nombres de README y un manifiesto
  raíz malformado; se conservan únicamente los binarios y manifiesto canónicos.
- `Install/list` termina en un único punto de salida; se retiró una cola histórica
  inalcanzable y se conservó antes del cierre el respaldo de `conexao_legacy`.
- Los cuatro marcadores de versión escriben la versión normalizada v7.01 aunque
  la fuente remota esté vacía o todavía informe v7.00.
- El manifiesto incremental incluye los módulos saneados de impacto, puente y
  conexión legacy para que también se propaguen fuera de la instalación total.
- El instalador reconoce versiones `v7.01`, `V7.01` y `V-7.01` y escribe la
  versión canónica `v7.01 N3N3-1A-PR0-CODE`.
- No se modificaron usuarios, HWID, licencias, precios, bots modernos ni la
  lógica de Protocolo Claro v1.15.
