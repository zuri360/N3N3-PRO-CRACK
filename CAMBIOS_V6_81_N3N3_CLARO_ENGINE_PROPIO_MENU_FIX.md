# N3N3-IA-PRO v6.81 — N3N3 Claro Engine propio + corrección menú

- Corrige el conflicto de selección que hacía que `[19] PROTOCOLO CLARO` abriera `SEGURIDAD`.
- Reubica Protocolo Claro inmediatamente debajo de `[15] MENU CHECKUSER` como `[16] PROTOCOLO CLARO` en el menú embebido principal.
- Los puertos de Protocolo Claro se muestran en MODO DE CONEXION solamente cuando `n3n3-claro.service` está realmente activo y el puerto está escuchando.
- Cuando está autorizado pero detenido muestra `HABILITADO / INACTIVO`; cuando no está autorizado muestra `PREMIUM / BLOQUEADO`.
- Sustituye el componente licenciado de terceros por `N3N3 Claro Engine v1.0.0`, implementación clean-room propia en Python (TCP/TLS/HTTP -> SSH) que reproduce el flujo de administración/proxy usado por el módulo, sin copiar ni modificar el binario de terceros.
- No se declara compatibilidad con un protocolo propietario no documentado a nivel de wire-format; la implementación propia cubre listeners TCP/TLS/HTTP, forwarding SSH, autenticación configurable, puertos, logs y estadísticas.
- Elimina binarios DT/DTProto del paquete v6.81 y no usa token DT.
- La autorización del producto integrado continúa siendo CLR + KEY/HWID mediante N3N3 Manager; la KEY principal N3N3 no se modifica.
- Mantiene alias `dtproto_menu_es` y `dtproto_instalador_es` únicamente para compatibilidad de actualización; ambos redirigen al motor propio y no usan componentes de terceros.
- El instalador migra puertos/configuración vieja sin migrar `server.token`, genera certificado TLS propio y, al completar la migración, retira el servicio/binario legacy.

- Revisión comparativa del paquete externo aportado: se incorporó la idea genérica de `ESTADO DETALLADO` del servicio y respaldo previo de configuración al actualizar; no se incorporaron sus binarios `proto-server`, ya que ese paquete confirma que siguen requiriendo la licencia/token del tercero.
- El menú propio acepta `N3N3_CLARO_INSTALLER` para que el mismo runtime pueda reutilizarse de forma segura dentro de N3N3-CLARO-PRO sin depender de rutas del script principal.
