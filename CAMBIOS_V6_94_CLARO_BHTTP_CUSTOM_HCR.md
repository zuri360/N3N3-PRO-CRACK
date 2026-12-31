# N3N3-IA-PRO v6.94 — BHTTP Custom/HCR opcional

- Agrega `[09] BHTTP CUSTOM (HTTP CUSTOM)` dentro del menú Protocolo Claro.
- El nuevo motor queda desactivado por defecto y solo se instala al elegir esa opción.
- Usa servicio independiente `n3n3-bhttp-custom.service` y configuración `/etc/n3n3-claro/hcr/hcr.conf`.
- Conserva los parámetros extraídos del instalador HTTP Custom:
  - destino `127.0.0.1:22`;
  - transporte `auto`, `plain` o `tls`;
  - `max-download-frame=6144`;
  - `download-poll-timeout=8s`;
  - puerto predeterminado `8080`.
- Comprueba que el puerto esté libre y nunca detiene otro servicio para ocuparlo.
- Reutiliza el certificado Claro o genera uno local si se elige TLS/auto.
- Refuerza systemd para carga alta: reinicio permanente, sin límite de intentos, `LimitNOFILE=1048576` y `TasksMax=infinity`.
- La revocación CLR/N3PC también detiene BHTTP Custom.
- No reemplaza ni modifica N3BHTTP, Proxy Claro, UDPGW, usuarios SSH, bots o licencias.
- El binario recibido es cerrado, estático, sin secciones y únicamente amd64; se conserva byte por byte con SHA-256 `68a66ed49750965680315a60ce05260cdbb77c2b86b3a80938844cb4855fa085`.
- Marcadores: `N3N3_BHTTP_CUSTOM_HCR_V694`, `N3N3_CLARO_BHTTP_CUSTOM_MENU_V694`.

La integración y su unidad systemd fueron validadas sin ejecutar el binario cerrado. La compatibilidad real con la configuración de la aplicación HTTP Custom debe probarse en una VPS amd64.
