# N3N3-IA-PRO v6.86

- Corrige el probe BHTTP asimétrico utilizado por Frontera VPN 1.0.20:
  MODE_UPLOAD prueba una petición grande y MODE_DOWNLOAD exige una respuesta
  grande. La calibración 1399 ahora recibe los 11.259 bytes esperados.
- Al habilitar/instalar Protocolo Claro libera automáticamente 80, 443 y 7400.
- Al crear o iniciar un puerto ocupado intenta detener y finalizar únicamente
  el proceso que posee ese listener, y verifica que quede libre.
- Los selectores aceptan tanto el número de la lista (`1`) como el puerto real
  (`7200`).
- Iniciar, parar y reiniciar ahora verifican el listener real y muestran el
  estado de systemd si la operación falla.
- UDPGW solo aparece ON cuando el PID principal escucha realmente en su puerto.

No se modificaron usuarios, cuotas GB, Mini Banner, BadVPN, CheckUser, backups,
TOKEN/HWID, licencias normales ni licencia Backend.

