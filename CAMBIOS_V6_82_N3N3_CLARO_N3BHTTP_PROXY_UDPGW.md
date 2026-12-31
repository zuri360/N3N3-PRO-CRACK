# N3N3-IA-PRO v6.86 — N3N3 Claro Engine v1.3 / N3BHTTP v1

- Reemplaza el motor Claro v6.81 por dos binarios propios Go, estáticos y multi-arquitectura.
- N3N3 Claro Proxy: TCP/TLS/HTTP, Upgrade, CONNECT→SSH, bridge SSH/OpenVPN/SOCKS, respuesta HTTP, límites/timeouts y N3BHTTP v1 propio con SID, secuencias, ACK, batch, probe y ventana.
- N3N3 UDP Gateway: implementación propia del framing público BadVPN udpgw IPv4, con métricas y límites.
- Un servicio systemd por puerto proxy y por puerto UDPGW.
- Puertos visibles sólo cuando el servicio N3N3 correspondiente está realmente activo.
- Se conserva el control CLR + KEY/HWID del Manager. No usa token DT/VT ni binarios de terceros.
- Se eliminan módulos activos heredados dtproto_* y el servidor Python v6.81; los changelogs históricos se conservan.
- No se modifica la KEY-CODE principal N3N3 ni el Backend.

Nota: N3BHTTP v1 es un protocolo propio N3N3 inspirado en capacidades observables (sesiones, batch, ACK, probe), no un clon byte-a-byte de framing privado de terceros.

- N3BHTTP v1.1: upload concurrente fuera de orden con reensamblado por secuencia, perfil configurable 32/16 conexiones, chunk 1399/32768, batch 8, stride 256 y límite de sesiones.
- Probe propio ampliado para calibrar tamaño de subida sin abrir una sesión SSH.

## Arquitectura validada con logs de cliente
- El servidor Claro termina entregando un stream al SSH local (puerto 22).
- La negociación SSH/PAM, creación de SOCKS5, DNS por SOCKS/SSH, interfaz TUN y tun2socks ocurren del lado cliente Android; no se duplican innecesariamente en la VPS.
- Perfil N3BHTTP por defecto alineado a la arquitectura observable: 32 slots download, 16 upload, batch 8, chunk download 1399, upload 32768, stride 256 y ventana 8 MiB.
- El framing N3BHTTP es propio N3N3 y requiere cliente N3BHTTP propio; no se declara compatibilidad byte-a-byte con clientes privados de terceros.
