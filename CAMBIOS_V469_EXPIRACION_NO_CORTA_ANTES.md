# V-4.69 - Vencimiento real corregido

- Ajuste puntual de vencimiento SSH para evitar que el usuario deje de conectar un día antes.
- Linux bloquea al inicio de la fecha técnica `-e`; ahora el script guarda internamente un día técnico extra y mantiene visible la fecha comercial solicitada.
- Aplicado a creación/renovación SSH, TOKEN/HWID, IA y bots que crean usuarios.
- Listas y contadores siguen mostrando vencido cuando corresponde, sin adelantar el corte.
- No se modificaron bots/IA/PDIRECT/backups/menús fuera de la lógica de fecha de vencimiento.
