# N3N3-IA-PRO v6.58

Cambios puntuales solicitados:

1. Usuario por GB activa automáticamente TRAFICO REAL POR USUARIO cada 1 minuto.
   - Si ya estaba activo, conserva contadores y configuración.
   - Mantiene cron y persistencia systemd mediante trafico_usuarios --enable-auto.

2. Mini Banner Custom HTTP Custom: activación guiada en una sola opción.
   - Solicita reseller/crédito.
   - Solicita intervalo de sincronización de tráfico.
   - Permite elegir plantilla visual.
   - Permite elegir color del reseller entre colores predefinidos.
   - Activa centrado automáticamente.
   - Activa sincronismo y TRAFICO REAL POR USUARIO automáticamente.
   - Activa autostart automáticamente.
   - Mantiene disponibles las opciones individuales para editar después.

No se modificó la lógica de usuarios SSH comunes, TOKEN, HWID, backups, clones, bots, CheckUser ni red.
