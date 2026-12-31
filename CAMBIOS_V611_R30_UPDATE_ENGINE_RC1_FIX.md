# v6.16 - UPDATE ENGINE RC=1 FIX

- Actualización desde popup u opción [01] queda automática: mantener usuarios = 1 y reseller = N.
- Instalación limpia sigue preguntando manualmente mantener/pisar base y reseller s/n.
- Si la KEY está bloqueada: bloquea. Si Manager no autoriza o no responde: no actualiza y no rompe.
- Fix rc=1: el instalador ya no vuelve a pedir KEY durante update automático y se captura el rc real del bash.
- Versión visual simplificada: v6.16.
