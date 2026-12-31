# V-4.38 - Reparación activación Bot Telegram SSH

- Se corrigió el arranque del Bot Telegram SSH sin tocar el resto del script.
- La opción [02] ACTIVAR / REINICIAR BOT ahora valida configuración, regenera el bot, verifica sintaxis Python y reinicia el servicio.
- Se agregó respaldo de arranque directo si systemd no está disponible o falla.
- Se muestra modo de ejecución: SYSTEMD, DIRECTO u OFF.
- Se mejoró [04] PROBAR CONEXION BOT con verificación Telegram API y limpieza de webhook anterior.
- Se mejoró [06] VER LOGS para mostrar journalctl y log directo.
- Se mejoró [07] ESTADO SYSTEMD mostrando modo real y PID directo.
- Se mejoró [08] REPARAR / REGENERAR BOT sin borrar token ni configuración.
