# V-4.76 — Optimizar VPS / Update Ubuntu-Debian seguro

- Se agregó módulo aislado `Modulos/optimizar_vps`.
- Después de validar la KEY-CODE, el instalador prepara la VPS antes de instalar N3N3-IA-PRO.
- Repara `dpkg`, dependencias rotas y APT sin matar procesos activos.
- Actualiza Ubuntu/Debian con upgrade seguro, sin `dist-upgrade` ni `full-upgrade` automático.
- Instala complementos base necesarios para evitar fallos por paquetes faltantes.
- Limpia paquetes huérfanos y caché APT.
- La opción existente `[22] OPTIMIZAR VPS` ahora usa el optimizador seguro.
- No toca usuarios, tráfico, bots, backups, token, HWID, SSH ni configuración del Manager.
