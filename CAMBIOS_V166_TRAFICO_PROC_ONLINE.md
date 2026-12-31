# V-1.66 N3N3-1A-PR0-CODE

Cambio puntual sobre el módulo `trafico_usuarios`.

- No se tocó licencia, Auto Menu, CheckUser, BadVPN, update ni otros módulos.
- Se agregó medición por procesos online reales, usando la misma base que `USUARIOS ONLINE`: procesos `sshd`, `sshd-session` y `dropbear` por usuario.
- Se usa `/proc/PID/io` para medir deltas por usuario y se limita contra el delta real de red para evitar sobreconteo.
- Se mantiene `SISTEMA` para tráfico no atribuible y para cerrar contra RED GLOBAL.
- El diagnóstico ahora muestra `procesos online medibles`.
