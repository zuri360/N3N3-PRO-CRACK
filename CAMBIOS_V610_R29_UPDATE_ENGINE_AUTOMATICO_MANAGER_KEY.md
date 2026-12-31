# v6.16 - UPDATE ENGINE AUTOMATICO MANAGER KEY

- Solo se tocó el sistema de actualización.
- Antes de descargar, valida KEY-CODE/HWID/licencia contra Manager.
- Si Manager indica BLOQUEADO/DESACTIVADO, bloquea N3N3-IA-PRO.
- Si Manager no responde o no autoriza, no actualiza y no toca módulos.
- Si está autorizada, descarga instalador seguro desde Manager /dl.
- En actualización por popup o [01], responde automático: mantener usuarios = 1, reseller = N.
- En instalación limpia, las preguntas siguen manuales.
- El cliente de licencia CODE-KEY usa fallback local en actualización automática para no cortar el impacto si falla la descarga remota.
