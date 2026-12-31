# V-4.37 - UI responsive para zoom Termius/Juice/PC

- Ajuste visual solamente: no modifica usuarios, IA, backups, servicios ni lógica funcional.
- `Modulos/menu` ahora recalcula el ancho al redibujar y nunca dibuja más ancho que las columnas reales del terminal.
- `Modulos/n3n3_ui` pasa de ancho fijo a ancho dinámico para submenús que usan la UI común.
- IA (`ModulosIA/n3n3_ia_assistant`) también adapta su recuadro al zoom/pantalla.
- Ajustados submenús con UI propia para evitar deformación en zoom: GB, gestión de usuarios, tráfico, bots Telegram/WhatsApp.
- Compatibilidad con Termius/Juice: si el zoom reduce columnas, se truncan textos largos antes de envolver líneas.
- Se mantiene máximo de ancho pro en pantallas grandes.
