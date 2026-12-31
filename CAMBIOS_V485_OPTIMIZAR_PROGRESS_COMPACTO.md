# CAMBIOS V486 - Optimizar VPS con progreso compacto

- Se oculta la salida larga de APT/DPKG durante la instalación y optimización normal.
- Se agrega pantalla compacta con barra de progreso para Optimizar VPS.
- Los detalles completos de apt-get, dpkg y needrestart quedan en /var/log/n3n3-ia-pro/.
- En preinstalación, el usuario ve solo etapas limpias y porcentaje.
- En opción manual [22] Optimizar VPS, la reparación/actualización usa la misma pantalla compacta.
- No se tocaron bots, tráfico, usuarios por gigas, HWID/TOKEN, backups, Manager, CheckUser ni redirección de puertos.
