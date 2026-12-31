# N3N3-IA-PRO v6.91 — BOT ADMIN TOKEN / HWID

- El Bot Admin VPS incorpora el botón `TOKEN / HWID`.
- Los comandos `/token` y `/hwid` abren el submenú administrativo desde Telegram.
- Permite crear TOKEN, HWID clásico y HWID HTTP Custom 64+.
- Permite listar, consultar, renovar, bloquear/desbloquear y eliminar TOKEN/HWID.
- La eliminación exige una segunda confirmación exacta y conserva respaldo previo.
- Todas las operaciones reutilizan `usuarios_token_hwid`, `User-TOKEN`, `User-HWID`, `usuarios.db`, la clave única TOKEN y el tratamiento de HWID largo ya existentes.
- Los argumentos se ejecutan sin shell y las modificaciones se serializan con bloqueo local.
- No se modifican las funciones de usuarios SSH comunes del Bot Admin.
- No se modifican ventas, clientes, revendedores, pagos, licencias, Protocolo Claro ni los otros bots.
