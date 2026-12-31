# CAMBIOS V-4.81 — APT SKIP PROFESIONAL EN INSTALACIÓN

## Objetivo
Evitar que la instalación limpia de N3N3-IA-PRO quede clavada esperando APT/DPKG cuando Ubuntu/Debian tiene procesos automáticos o locks activos.

## Cambios
- En instalación limpia, si APT/DPKG está ocupado, se omite el update del sistema y continúa la instalación de N3N3.
- Se muestra un cartel profesional único recomendando completar luego desde `[22] OPTIMIZAR VPS -> [01]`.
- Se ignora el falso bloqueo `unattended-upgrade-shutdown --wait-for-signal`, que puede quedar activo días sin estar instalando paquetes.
- Se evita repetir listados de procesos cada 10 segundos en pantalla.
- En modo manual `[22] OPTIMIZAR VPS`, la espera de APT es corta y compacta.
- Si falla `apt update`, `upgrade` o la instalación de complementos base durante preinstalación, no se cancela N3N3: se recomienda optimizar luego desde el menú.

## No se toca
- Bots Telegram/WhatsApp
- Tráfico
- Usuarios por gigas
- HWID/TOKEN
- Backups
- Manager
- CheckUser
- Redirección de puertos
