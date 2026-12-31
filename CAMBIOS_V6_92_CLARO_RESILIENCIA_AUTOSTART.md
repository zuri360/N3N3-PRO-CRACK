# N3N3-IA-PRO v6.92 — CLARO RESILIENTE Y AUTO-START

- Refuerza Proxy N3BHTTP y UDP Gateway sin cambiar sus configuraciones.
- Las unidades usan `Restart=always` y reintentos ilimitados de systemd.
- Eleva `LimitNOFILE` a 1.048.576 para soportar más conexiones simultáneas.
- Agrega `TasksMax=infinity`, cierre controlado y recuperación de unidades fallidas.
- Todos los puertos configurados quedan habilitados para iniciar con la VPS.
- La reparación reinicia tanto Proxy como UDPGW y limpia el estado `failed`.
- La actualización automática preserva unidades deshabilitadas por licencia o por el administrador.
- No modifica puertos, certificados, respuesta HTTP, parámetros BHTTP, usuarios SSH ni licencias.

