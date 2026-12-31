# N3N3-IA-PRO v7.06 — usuarios y Seguridad IA simple

Fecha: 2026-09-07

## Usuario TEST

- Comprueba `at` y `atd` antes de crear la cuenta.
- En Ubuntu/Debian intenta instalar automáticamente el paquete `at`; conserva
  compatibilidad con `dnf` y `yum`.
- Habilita el autoarranque de `atd` para que el vencimiento funcione después de
  reiniciar la VPS.
- Si no puede programar la eliminación, revierte la cuenta y sus registros para
  no dejar un usuario TEST permanente por error.

## Bot Admin TOKEN/HWID

- Los dos botones HWID aceptan valores de 3 a 128 caracteres.
- El tipo se detecta automáticamente: clásico de 3 a 32 o largo de 33 a 128.
- Un HWID clásico pegado desde el botón HTTP Custom ya no se rechaza por haber
  elegido el botón equivocado.
- La lista ONLINE muestra `alias | TOKEN/HWID: cuenta`; SSH conserva su formato.
- El monitor local muestra columnas separadas de alias, cuenta y tipo.
- No cambia límites, vencimientos, contraseñas, administradores ni cuentas ya
  creadas.

## Seguridad IA / Anti-Ataque

- Menú principal reducido a ocho acciones claras, con activación completa en un
  paso y acceso a todas las opciones anteriores dentro de `OPCIONES AVANZADAS`.
- Eventos explicados en lenguaje simple: quién fue detectado, motivo, nivel,
  recomendación y acción guardada.
- Separa cuentas locales de IP externas para evitar atribuir a un cliente un
  ataque de autenticación recibido desde Internet.
- Para TOKEN/HWID muestra alias y tipo cuando esa información está disponible.
- Conserva bloqueo automático únicamente ante nivel ROJO confirmado en dos
  análisis, lista segura, bloqueos reversibles y auditoría.
- Mantiene los límites de bajo consumo: CPU 5 %, RAM 96 MB, máximo 20 segundos
  por ejecución y análisis cada 45 segundos.

## Alcance del registro

La seguridad observa metadatos locales de conexión (cuenta, IP, puertos,
volumen, destinos y fallos de autenticación). No inspecciona páginas, mensajes,
URLs HTTPS ni contenido de los clientes.

## Compatibilidad

- Actualización sobre v7.05 sin borrar usuarios ni configuraciones.
- Protocolo Claro permanece en v1.15.
- No reinicia ni cambia SSH, Dropbear, BadVPN, VPN ni puertos de servicio.
