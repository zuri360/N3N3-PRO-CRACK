# Core v7.78 - SlowDNS apps: motor corregido para resolvers con EDNS chico

## Problema (v7.76 / v7.77)
El motor N3N3-Tunnel con perfil Super Max (`-mtu 1472`) exigia que el resolver
anunciara un tamano EDNS de al menos 1472 bytes. Si anunciaba menos (Movistar y
otros operadores anuncian 1400 o 1232 segun el servidor que toque), respondia sin
datos (`NODATA: requester payload size 1400 is smaller than 1472`) y el tunel
quedaba colgado. Afectaba a cualquier cliente (app clasica o N3N3).

## Arreglo
- Binario nuevo del server (SHA `bf1863921ffe2f99bca0a8dd84843b4a388b99a286664ba72a4684b8f1ca5cc3`):
  acepta solicitantes desde 512 bytes y ajusta cada respuesta al tamano que anuncian
  y al nombre real de la pregunta. Si no entra nada util, responde vacio y guarda
  el paquete para la proxima respuesta.
- Mismo `ExecStart` (Super Max: `-mtu 1472 -window 4096 -window-up 2048`, MTU efectivo 1169).
- El modulo solo cambia `APPS_BIN_SHA256`. Cada VPS detecta que su motor no coincide,
  baja el nuevo (bundle local -> Manager -> GitHub), lo verifica por SHA, lo reemplaza
  y reinicia solo el SlowDNS de apps. HTTP Custom no se toca.

## Verificado
Prueba local con resolver que anuncia 1400 y 4096, cliente dnstt clasico y cliente N3N3:
server viejo con 1400 falla (los dos clientes), server nuevo anda en los 4 casos.
En el moto g84: cliente clasico de la app del panel (4.6.24+n2) contra `ns5` con el
server parcheado -> banner SSH.
