# N3N3-IA-PRO v6.87

Actualización limitada a la presentación y detección del Protocolo Claro:

- `[16] PROTOCOLO CLARO` muestra todos los puertos activos del método.
- Los puertos Proxy/BHTTP conservan la marca `ssl:` cuando corresponde.
- Los puertos UDP Gateway aparecen como `udp:PUERTO`, por ejemplo `udp:7400`.
- El estado del método queda activo si está escuchando un Proxy/BHTTP o un UDPGW administrado por N3N3 Claro.
- El encabezado principal agrega `CLARO PROT (✔)` en `SERVICIOS ACTIVOS` cuando el servicio está realmente en ejecución.

No se modificó el motor N3BHTTP, el orden del stream, SSH/PAM, cuotas, usuarios ni otros servicios.
