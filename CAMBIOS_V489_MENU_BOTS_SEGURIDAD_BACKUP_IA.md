# V-4.89 - Menú Bots / Seguridad / Optimizar + IA Backup

Cambios aplicados sobre V-4.88:

## Menú principal
- [21] MAS OPCIONES se reemplaza por [21] BOT/S INTEGRACION.
- [22] OPTIMIZAR VPS se renombra a [22] OPTIMIZAR VPS / MAS OPCIONES.
- Se agrega [25] SEGURIDAD.
- Si hay ventas pendientes, AUTORIZAR VENTAS queda en [26] para no perder la función.

## BOT/S INTEGRACION
Agrupa sin cambiar lógica:
- BOT WHATSAPP SSH.
- BOT TELEGRAM SSH.
- BOT REVENTA / TELEGRAM-WA.
- RESELLER.

## SEGURIDAD
Agrupa sin cambiar lógica:
- BLOQUEAR USUARIO.
- BLOQUEADOR DE SITIOS.
- INFO VPS / SISTEMA.
- FIREWALL (PRO).
- BLOQUEAR TORRENT.
- PROTECCION ANTI-DDOS.
- CLAVE ROOT.

## OPTIMIZAR VPS / MAS OPCIONES
Agrupa:
- OPTIMIZAR VPS.
- SPEEDTEST.
- CONTADOR TRAFICO.
- MONITOREAR TRAFICO RED.
- TRAFICO TOTAL.
- TCP TWEAKER.
- TRAFICO DE RED.
- DNS.
- TCP/BBR.
- Limpieza.
- Puertos activos.
- Reiniciar servicios.
- Reiniciar VPS.
- Swap.
- Monitorear procesos.
- Monitorear sistema.
- MAS OPCIONES.

## MAS OPCIONES
Queda dentro de OPTIMIZAR VPS / MAS OPCIONES y solo conserva herramientas extra no movidas:
- AGREGAR HOST.
- ELIMINAR HOST.
- ELIMINAR SCRIPT.
- TUNING / HERRAMIENTAS.
- SISTEMA AVANZADO.
- BANDA POR PROCESO.

BADVPN UDP se eliminó de MAS OPCIONES porque ya existe en otra parte del script.

## Backup / Restauración
Cada opción muestra una asistencia breve estilo IA antes de ejecutarse:
- Para qué sirve.
- Recomendación corta.
- Confirmación con ENTER para continuar.

No se tocaron bots internos, tráfico por usuario, usuarios por gigas, HWID/TOKEN, Manager, CheckUser ni redirección de puertos.
