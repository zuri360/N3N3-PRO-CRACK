# V-4.41 - Corrección visual real para zoom Termius/Juice/PC

- Se cambió el ancho AUTO del menú para que no use caja de 100 columnas cuando el cliente reporta menos de 120 columnas.
- Se agregó modo visual persistente en `/etc/N3N3/ui.conf`:
  - AUTO: seguro/responsive.
  - COMPACT: celular o zoom.
  - ULTRA: zoom muy aumentado.
  - WIDE: ancho PC.
- Desde el menú principal se puede escribir `zoom`, `pantalla`, `compacto`, `celular` o `ancho` para abrir el ajuste visual.
- Se aplicó el mismo cálculo de ancho a menú principal, UI común, IA, Bot Telegram, Bot WhatsApp y módulos visuales de usuarios/tráfico.
- No se modificó lógica de usuarios, IA, backups, pagos, servicios ni funciones internas.
