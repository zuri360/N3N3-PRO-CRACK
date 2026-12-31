# N3N3-IA-PRO v6.77 — Fix puntual renovar usuarios por GB

- Corrige `/usr/bin/renovar_gb: rep: command not found`.
- El módulo `renovar_gb` vuelve a ser autocontenido e incluye sus helpers locales: `rep`, `valid_gb`, `pick_user` y `pause_back`.
- Corrige el dibujado del encabezado de renovación para que respete el ancho real de la terminal.
- Se revisaron sin cambios funcionales las demás opciones de Usuarios por Gigas: crear, listar, bloquear/desbloquear, eliminar, online y verificar cuotas.
- No se modifican usuarios SSH comunes, TOKEN/HWID, tráfico, Mini Banner, BadVPN, backups, clonación, bots, CheckUser ni puertos.
