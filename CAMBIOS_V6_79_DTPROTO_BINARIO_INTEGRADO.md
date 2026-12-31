# N3N3-IA-PRO v6.79 — DTProto binario integrado

Cambio acotado sobre v6.78.

- Integra dentro de N3N3 el binario `proto-server-linux-amd64` v3.2.0 suministrado por el propietario del acceso.
- SHA256 fijado y verificado: `6188304c29f20159d64d2d66a766aa7d4e4d7671334af6fbf9a2288374321e2b`.
- El instalador de Protocolo Claro ya no descarga binarios desde repositorios DTunnel externos.
- Busca únicamente copia local N3N3, N3N3 Manager propio o RAW_BASE propio configurado.
- El token oficial DTProto NO se incorpora ni se guarda en el repositorio/Manager; sigue solicitándose al configurar el componente.
- Arquitectura incluida: x86_64 / linux-amd64.
- No se modifica la KEY-CODE normal de N3N3, usuarios, tráfico, Mini Banner, BadVPN, bots, backups ni demás módulos.
