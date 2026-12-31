# CAMBIOS V-5.57 - GitHub primero + Manager respaldo seguro

- Actualización automática/popup: descarga primero `N3N3-PRO` desde GitHub RAW.
- Protección anti-traba: timeout corto, 2 intentos y fallback automático al Manager.
- Manager queda como respaldo si GitHub falla, se corta o entrega archivo inválido.
- Anti-downgrade sigue activo: valida que el instalador descargado tenga la versión esperada o superior.
- Verificador de impacto y forzador de impacto mantienen la misma lógica de módulos críticos.
- No se tocaron usuarios, pagos, licencias, HWID/TOKEN, backups ni servicios.
