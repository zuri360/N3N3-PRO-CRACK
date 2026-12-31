# V-2.9 — Fix eliminar usuario GB

Cambio puntual en `Modulos/gestion_gb`:

- Corrige la opción `[06] ELIMINAR USUARIO GB`.
- El usuario eliminado ya no queda listado en `[02] LISTA USUARIOS GB`.
- La eliminación ahora limpia `quota_gb.db`, `trafico_usuarios.db`, `usuarios.db`, `Exp` y archivos asociados del usuario.
- No se modificaron otros módulos ni lógica del script.
