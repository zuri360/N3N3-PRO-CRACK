# V-4.33 - Asistente IA N3N3 integrado

## Agregado
- Módulo nuevo `n3n3_ia_assistant` con IA básica local y modo avanzado opcional.
- Opción `[24] ASISTENTE IA N3N3` en el menú principal.
- Estado IA en cabecera: apagada, básica o avanzada, siempre en modo dormida hasta recibir orden.
- Acceso rápido escribiendo `ia`, `ayuda` o `asistente` en el menú principal y submenús propios del panel.
- Buscador de opciones del panel.
- Diagnóstico general VPS.
- Revisión de conexiones, puertos y servicios.
- Revisión de bots WhatsApp / Telegram, PM2, Node, servicios y logs.
- Asistente de Backup y Restauración sin reemplazar el módulo existente.
- Historial de acciones IA en `/var/log/n3n3-ia-pro/ia_history.log`.
- Configuración segura en `/etc/N3N3/ia.conf`.

## Seguridad
- La IA no ejecuta comandos libres del sistema.
- Usa lista blanca de módulos y acciones del panel.
- Acciones delicadas piden confirmación.
- El modo avanzado es opcional y no se activa sin API Key.

## Integración
- Se tocó solamente el menú principal para mostrar estado IA, opción `[24]` y acceso rápido `ia`.
- No se modificaron los módulos funcionales existentes.
