# V-4.20 - Reparación CheckUser SSL Panel

- Corrige la opción [20] MENU CHECKUSER > [02] CHECKUSER CON DOMINIO-PANEL NUEVO.
- Si falta el módulo checkuser_ssl_panel en /bin, lo recupera automáticamente desde el Manager.
- Si no puede descargarlo, instala una copia integrada mínima para no depender de Dropbox ni de otro repositorio.
- Se agregó checkuser_ssl_panel al fallback crítico del instalador.
- No se tocaron usuarios, licencias, backups, BadVPN, Manager ni menú principal.
