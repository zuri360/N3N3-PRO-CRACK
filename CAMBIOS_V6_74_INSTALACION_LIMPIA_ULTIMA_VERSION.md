# N3N3-IA-PRO v6.74

Corrección puntual de instalación limpia desde Manager.

- El paquete v6.73 ya contenía los módulos v6.73, pero `Install/list` y varios bootstrap seguían grabando `v6.63` como versión instalada.
- Una VPS nueva quedaba marcada como v6.63 y luego recibía inmediatamente el popup de actualización a v6.73.
- v6.74 sincroniza únicamente los marcadores de versión usados por instalación/actualización para que una VPS limpia quede instalada directamente en la versión del paquete.
- Las VPS con versiones anteriores conservan el sistema normal de aviso/actualización.
- No se modifica ninguna función de usuarios, puertos, backup, bots, CheckUser, tráfico ni servicios.
