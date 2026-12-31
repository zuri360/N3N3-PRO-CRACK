# N3N3-IA-PRO v6.63 — BadVPN 7300 por defecto + auto-start

Cambio puntual sobre v6.62:

- Corrige el puerto BadVPN principal por defecto: **7300** (no 2700).
- `[01] ACTIVAR BADVPN 7300 + AUTOSTART` inicia el puerto 7300 y habilita `systemd` para arrancar tras reinicio.
- `[02] AGREGAR OTRO PUERTO + AUTOSTART` se mantiene para puertos adicionales.
- Si una VPS ya tiene otro puerto configurado, la actualización no lo elimina ni lo apaga por sí sola.
- No se modificó ninguna otra función del script.
