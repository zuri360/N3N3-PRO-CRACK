# V-4.16 - MINI BANNER PYDIRECT EDITABLE

Cambios aplicados:

- Se agregó dentro de MODO DE CONEXION > WEBSOCKET/REDIR. PY > PDIRECT / WEBSOCKET la opción:
  [03] MINI BANNER PYDIRECT

- La opción permite editar solo la frase interna del RESPONSE 101 de PDirect.py:
  HTTP/1.1 101 <strong>FRASE</strong>

- El menú muestra al costado la frase actualmente configurada.
- Se validan caracteres seguros: letras, números, espacios, punto, guion y guion bajo.
- Se bloquean caracteres especiales para no dañar el archivo ni la base del script.
- Al guardar, se respalda PDirect.py y se reinician los servicios PDirect activos para aplicar el cambio.

Archivos tocados:
- Modulos/redireccion_python
- archivos de versión

No se tocaron usuarios, licencias, backups, Manager, BadVPN, CheckUser ni menú principal.
