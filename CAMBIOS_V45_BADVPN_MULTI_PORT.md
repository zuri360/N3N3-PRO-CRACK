# V-4.5 - BadVPN multipuerto

Cambios puntuales:

- Se corrigió `Modulos/badvpn` para permitir abrir puertos BadVPN adicionales sin cerrar el puerto que ya estaba activo.
- `[02] ACTIVAR OTRO PUERTO` ahora crea un servicio independiente por puerto usando `badvpn-udpgw@PUERTO.service`.
- `[01] ACTIVAR PUERTO 7300` mantiene el puerto principal.
- `[03] REINICIAR BADVPN` reinicia todos los puertos configurados.
- `[04] DETENER / DESHABILITAR` sigue deteniendo todos los BadVPN.
- El estado ahora muestra puerto principal, puertos configurados y puertos activos.

No se tocaron usuarios, licencias, backups, menú principal, herramientas, tráfico, mantenimiento ni actualización GitHub.
