# V6.22 - FIX instalación desde Manager local-first

- No cambia diseño ni opciones.
- Ajuste coordinado con Manager v2.60 para que una instalación limpia descargue módulos desde el bundle local del Manager, no desde GitHub incompleto.
- Evita que Install/list borre comandos base y queden como command not found si una descarga remota falla.
