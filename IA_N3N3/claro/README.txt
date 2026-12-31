N3N3 Claro Engine v1.5.0 / integración N3N3 v7.07

MiniScript independiente para VPS con otro script instalado.
Comando principal: menu2
Licencia propia: KEY-CODE N3PC + HWID validada contra N3N3 Manager.

Motor propio incluido:
- N3N3 Claro Proxy v1.5.0 (BHTTP binario compatible con el contrato de
  BhttpBridge/Frontera 1.0.20, TCP/TLS/HTTP, SSH/OpenVPN/SOCKS y N3BHTTP propio)
- Sin tokens VT/DT ni dependencias de binarios Veltrix/DTProto.
- N3N3 UDP Gateway v1.0.0 (framing BadVPN udpgw IPv4 clean-room)
- BHTTP Custom/HCR opcional para configuraciones HTTP Custom (amd64).

No usa token DT/VT ni descarga binarios de DTunnel/Veltrix.
N3BHTTP v1 es protocolo propio N3N3 con SID, secuencias, ACK, batch, probe y ventana.

Perfil N3BHTTP por defecto: 32 descargas / 16 subidas concurrentes, batch 8, chunk 1399/32768, stride 256, ventana 8MiB.
El servidor puentea hacia SSH local; SOCKS5/TUN/tun2socks se implementan en el cliente.

Resiliencia v6.92:
- Auto-start de Proxy y UDPGW al reiniciar la VPS.
- Reinicio permanente ante caída bajo carga, sin límite de reintentos.
- Límite de archivos abiertos elevado para muchas conexiones simultáneas.
- Puertos, certificados y parámetros existentes se conservan.

BHTTP Custom v7.00:
- Nueva opción [09], desactivada por defecto.
- Servicio independiente `n3n3-bhttp-custom.service`.
- Destino SSH 127.0.0.1:22 y transporte auto/plain/tls.
- Dos perfiles seleccionables: OPTIMIZADO (plain/4000/3s, 8192 conexiones,
  512 sesiones y 256 por IP) y TURBO (plain/2048/3s, 8192 conexiones y
  1000 sesiones por IP).
- OPTIMIZADO conserva el frame que mejor descarga obtuvo y adopta la espera
  corta de TURBO, sin estadísticas ni límite explícito de memoria.
- TURBO reproduce la configuración de alta concurrencia comprobada e incluye
  estadísticas cada 15s, LimitNOFILE 65535 y MemoryMax 1G.
- El EQUILIBRADO anterior y cualquier configuración manual se conservan hasta
  elegir expresamente un perfil nuevo; no se cambian durante la actualización.
- El frame HCR sigue validándose hasta el máximo real de 16384 bytes para
  configuraciones manuales.
- No reemplaza ni modifica N3BHTTP, Proxy Claro o UDPGW.
