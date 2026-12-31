# N3N3-IA-PRO v6.59

Cambio puntual solicitado: compatibilidad de lectura de RAM, CPU y DISK en Debian 10, 11 y 12, conservando Ubuntu.

- RAM: lectura primaria desde /proc/meminfo, independiente del formato/localización de `free`.
- CPU: cálculo directo con dos muestras de /proc/stat, sin depender de `top`.
- Cores: `nproc`, `getconf` y /proc/cpuinfo como respaldo.
- DISK: lectura robusta de la última línea POSIX de `df -P`/`df -kP`.
- Barras RAM/CPU/DISK adaptativas: reservan espacio para mostrar siempre porcentaje y valor real en terminales angostas/móviles.
- La línea CPU usa formato compacto `Nc` para conservar la información en pantallas pequeñas.

No se modificó la lógica de usuarios, tráfico, Mini Banner, backups, clonación, bots, CheckUser, puertos ni conexiones.
