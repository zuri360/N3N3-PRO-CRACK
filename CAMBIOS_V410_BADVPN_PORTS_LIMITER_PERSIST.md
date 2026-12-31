# V-4.10 - BadVPN puertos activos + Limiter persistente

Cambios puntuales aplicados:

- El encabezado del menú ahora muestra todos los puertos BadVPN activos, por ejemplo: BADVPN:7200,7300.
- Si hay más de un puerto BadVPN activo, ya no muestra solo el último puerto configurado.
- LIMITER SSH ahora queda como servicio systemd persistente: n3n3-limiter.service.
- LIMITER SSH se mantiene activo después de reiniciar la VPS o actualizar el sistema/script.
- LIMITER SSH solo se desactiva si el usuario entra al menú y elige desactivarlo.

No se tocaron usuarios, licencias, backups, herramientas, Manager, DNS, BadVPN interno ni actualización GitHub.
