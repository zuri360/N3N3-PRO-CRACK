# N3N3-IA-PRO v7.02 — Seguridad IA adaptativa

## Objetivo

Reemplaza la pantalla antigua de Fail2ban por una capa de seguridad por niveles,
compatible con los servicios ya instalados y diseñada para no limitar el ancho de
banda de los clientes.

## Modos

- **SEG MON:** registra y clasifica; no bloquea automáticamente.
- **SEG AUTO:** exige dos muestras rojas consecutivas y aplica una acción
  reversible. Las IP se bloquean temporalmente y los usuarios se deshabilitan
  cerrando sus sesiones.
- **SEG MAX:** emergencia temporal, con umbrales 25% más sensibles. Vuelve a
  `AUTO` automáticamente entre 10 y 360 minutos.

La instalación comienza siempre en `SEG MON`.

## Integración con IA

- Nueva opción `[12] SEGURIDAD IA / ANTI-ATAQUE` dentro del Asistente IA.
- Clasificador local sin enviar conexiones, páginas, mensajes ni payloads a una
  API externa.
- Si la IA principal y la capa Seguridad IA están activas, las decisiones y el
  historial quedan identificados como `ia-local`.
- El modo automático nunca elimina usuarios.

## Alertas y acciones

- Ventana roja en el menú principal cuando existe una alerta crítica confirmada.
- Permite aceptar la recomendación, bloquear usuario, bloquear IP, ignorar,
  posponer o activar el modo automático.
- Eliminar un usuario requiere escribir `ELIMINAR <usuario>` y crea un respaldo
  previo en `/root/SSHPLUS_BACKUPS/seguridad_pre_delete/`.
- Cada decisión se guarda en `/var/log/n3n3-security/actions.jsonl`.

## Detección y atribución

- Estados TCP `SYN-RECV`, conexiones simultáneas por IP y fallos recientes de
  autenticación.
- Actividad saliente por usuario Linux/N3N3, cantidad de destinos y puertos.
- Reconoce alias y tipo de cuenta `SSH`, `TOKEN` o `HWID` cuando la base local lo
  permite.
- Lista segura para IP y usuario; la IP de administración usada durante la
  instalación se agrega automáticamente.
- No realiza inspección profunda ni registra contenido de navegación.

## Firewall y arranque

- Tabla nftables exclusiva `inet n3n3_guard`; no vacía ni reemplaza UFW,
  iptables o las reglas existentes.
- Bloqueos manuales y automáticos reversibles.
- Timer `n3n3-security-scan.timer` con autoarranque tras reiniciar la VPS.
- Fail2ban conserva la protección de autenticación SSH/Dropbear y valida su
  configuración antes de aplicarla.

## Consumo máximo configurado

- Muestreo cada 45 segundos.
- `CPUQuota=5%`, `MemoryMax=96M`, `RuntimeMaxSec=20s`, prioridad baja de CPU e
  I/O.
- Logs semanales comprimidos y ocho rotaciones.

## Visibilidad

La línea `SERVICIOS ACTIVOS` muestra uno de estos estados:

- `SEG MON (◉)`
- `SEG AUTO (◉)`
- `SEG MAX (◉)`

## Límite técnico importante

La protección local puede cortar IP o cuentas abusivas una vez que el tráfico
llega a la VPS. Un ataque volumétrico que satura el enlace antes de llegar al
servidor requiere mitigación upstream del proveedor/hosting. La opción de
diagnóstico genera un informe sin claves ni payloads para enviarlo al hosting.
