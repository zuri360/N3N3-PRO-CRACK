# V-4.14 - Sincronización automática de URL Manager

- El cliente N3N3 ahora lee la URL pública enviada por el Manager durante /api/check o /api/activate.
- Si el Manager informa una URL nueva, la valida contra /health antes de guardarla.
- Si la URL nueva no responde, conserva la URL actual para no cortar conexión.
- Guarda registro en /etc/N3N3/manager_url_update.log.
- No cambia usuarios, backups, BadVPN, herramientas ni menú principal.
