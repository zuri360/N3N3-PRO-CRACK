# V-1.47 N3N3-1A-PR0-CODE

## Integración CheckUser-Go totalmente offline

- CheckUser 2052 PRINCIPAL ahora corre 100% en Python integrado.
  - No descarga binarios, no compila Go, no toca DNS externo.
  - Compatible con clientes CheckUser-Go: /check/USUARIO?deviceId=ID, /details/USUARIO, /count, /devices/list, /devices/list/USUARIO, /devices/delete/USUARIO.
  - Endpoint nuevo: /devices/delete/USUARIO para borrar dispositivos registrados.
  - Servicio systemd: n3n3-checkuser-go.service en puerto 2052 por defecto.
- Se removió toda la propaganda externa (DTunnel, dns.dtunnel.com.br, etc).
- Nueva opción [07] LIMPIAR LEGADO DTUNNEL: borra cualquier instalación previa del CheckUser-Go original que tenga propaganda.

## Fix BadVPN BAddr_Parse failed

- El bug venía del script viejo `badpro1` que escribía el unit file con `${BADVPN_PORT:-port}` literal.
  Systemd no expande esa sintaxis y badvpn-udpgw recibía `127.0.0.1:${BADVPN_PORT:-7300}` y fallaba con BAddr_Parse.
- Ahora `badpro` y `badpro1` son wrappers que delegan al script `badvpn` nuevo.
- El script `badvpn` detecta y borra unit files corruptos heredados (`clean_bad_units`) automáticamente al arrancar.
- Nueva opción [06] REPARAR UNIT FILE dentro del menú BadVPN.

## Fix Licencia no autorizada con Manager caído

- Grace period offline elevado a 30 días (era 7).
- Si el Manager está caído, se mantiene la sesión válida mientras la licencia cacheada esté dentro del grace.
- Si el Manager nunca se configuró pero hay licencia local OK, no bloquea.

## Modo de conexión

- Sin más errores `st_openssh: command not found` ni `port_text: command not found`.
- Funciones internas declaradas antes del menú.

## Auto Menu

- `n3n3_auto_menu_safe` bloquea relanzamientos dentro de los 10 minutos por TTY/sesión.
- Limpia profile cuando se desactiva.

## Versión

V-1.47 N3N3-1A-PR0-CODE
