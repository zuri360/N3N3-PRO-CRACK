# V-1.44 N3N3-1A-PR0-CODE

## Fix CheckUser 2052 principal

- La opción `[01] INSTALAR / ACTIVAR 2052` ya no depende de descargar dependencias Go.
- Se integra un servidor Python local compatible con endpoints principales:
  - `/check/USUARIO?deviceId=ID`
  - `/details/USUARIO`
  - `/count`
  - `/devices/list`
  - `/devices/list/USUARIO`
- El servicio mantiene el nombre `n3n3-checkuser-go.service` para no romper compatibilidad con el menú y actualizaciones previas.
- La compilación Go queda como opción secundaria `[07] COMPILAR GO OPCIONAL`.
- Se evita el error: `Falló descarga de dependencias Go` al activar el puerto 2052.
