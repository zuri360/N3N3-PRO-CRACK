# V-1.40 - BadVPN solo muestra puerto configurado

- Corregido el resumen PUERTOS ACTIVOS del menú principal.
- BADVPN ya no toma sockets UDP efímeros desde ss/netstat.
- Ahora lee solamente el puerto configurado en /etc/default/sshplus-badvpn o systemd.
- Aplicado también a Gestión de usuarios y CheckUser si muestran resumen de puertos.
