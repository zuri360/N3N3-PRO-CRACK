# V-4.61 - CheckUser persistente tras actualización

- Se preserva el CheckUser activo antes de instalar una actualización.
- Al finalizar la actualización se vuelve a habilitar/reiniciar el servicio CheckUser que estaba activo.
- Se repone watchdog de arranque para evitar que se apague después de reiniciar la VPS.
- No se activa CheckUser si antes de actualizar no había ninguno activo.
- No se tocaron bots, IA, usuarios, backups, PDIRECT ni ventas.
