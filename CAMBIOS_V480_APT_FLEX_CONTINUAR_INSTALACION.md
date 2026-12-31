# V-4.80 - APT flexible: continuar instalación si es posible

Cambios puntuales sobre V-4.79:

- Optimizar VPS en modo preinstalación usa espera flexible por APT/DPKG.
- Si APT/DPKG queda ocupado, muestra PID/proceso y no mata apt/dpkg manual.
- En instalación nueva, si no puede reparar/actualizar Ubuntu-Debian pero existen comandos base, continúa la instalación de N3N3-IA-PRO.
- Solo cancela si faltan herramientas mínimas del sistema y continuar dejaría una instalación incompleta.
- La barra de instalación ya no queda colgada en apt-get update ni apt install: si APT está ocupado, salta esos pasos y recomienda usar [22] OPTIMIZAR VPS después.
- No toca bots, tráfico, usuarios por gigas, HWID/TOKEN, backups ni Manager.
