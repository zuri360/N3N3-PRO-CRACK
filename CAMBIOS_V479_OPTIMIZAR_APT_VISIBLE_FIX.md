# V-4.79 - Optimizar VPS APT/DPKG visible

- Se corrige el bloqueo visual en Optimizar VPS cuando APT/DPKG está ocupado.
- Ahora muestra contador de espera, PID, tiempo activo, comando bloqueante y log.
- Se mantiene espera segura máxima de 600 segundos antes de intentar detener solo servicios automáticos apt-daily/unattended-upgrade.
- No mata procesos apt/dpkg manuales para evitar corrupción de paquetes.
- Muestra salida resumida de comandos apt/dpkg mientras repara/actualiza.
- No toca usuarios, bots, tráfico, backups, HWID/TOKEN ni Manager.
