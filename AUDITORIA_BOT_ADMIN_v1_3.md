# Auditoría y prueba — Bot Admin VPS v1.3

Fecha: 2026-09-08. Alcance: Bot Admin de Telegram, derivado del módulo incluido en N3N3-IA-PRO v7.08. Se revisó la API de `usuarios_token_hwid` en modo lectura. No se cambió ese módulo ni se recompilaron los paquetes completos.

## Diagnóstico reproducido

El código anterior ejecutaba `id` para consultar una cuenta. Cuando el nombre no existía, el comando devolvía error y salida vacía; la función de presentación convertía esa salida en `(sin salida)`. La condición `if existe` consideraba verdadero ese texto. Esto afectaba tanto a CREAR USUARIO como a CREAR TEST y bloqueaba el alta antes de `useradd`.

La prueba del código anterior reproduce exactamente ese recorrido: consulta fallida sin salida, mensaje «ya existe» y ninguna ejecución de `useradd`. En el código corregido, la existencia se consulta mediante `pwd.getpwnam`, con coincidencia literal del nombre; los mensajes de presentación no intervienen en la decisión.

El HWID de la captura tiene 32 caracteres. El mensaje «33 a 128» corresponde a una validación larga antigua. La base actual ya permitía autodetección; esto apunta a una copia de Python o un backend anteriores en esa instalación. No hubo acceso a la VPS para identificar cuál estaba ejecutando el cliente. El parche regenera el Python instalado y envía CLASSIC o LONG explícitamente al backend existente, de acuerdo con la longitud.

## Revisión punto por punto

| Área | Resultado del parche |
|---|---|
| Creación SSH y TEST | Consulta literal, comandos sin interpolación de shell, verificación de salida y de cuenta creada. |
| Contraseña y vencimiento de alta | Contraseña por entrada estándar; no se registra éxito si falla el paso. Retirada controlada del alta incompleta cuando conserva su identidad. |
| Bases de usuarios | Comparación exacta de nombres y escritura mediante archivo temporal. Se corrige la fila obsoleta del mismo SSH, conservando otras filas. |
| Entradas | Validación de cantidad de datos, días 1..3650, límites 1..9999, nombres y rutas. Nombres como `1juan` y alias como `José` se conservan. |
| TOKEN/HWID | Se preservan los valores y se selecciona CLASSIC/LONG. Se muestran los errores del backend; un mensaje «duplicado» por sí solo no habilita una eliminación. |
| Cuentas existentes | Respaldo previo, sí/cancelar, caducidad, nombre/tipo/estado revalidados y uso único de la confirmación. |
| Varias cuentas administradoras | Se conservan propietario, altas/bajas de secundarios y controles de permisos; se vuelve a consultar autorización antes de actuar tras esperar un bloqueo. |
| Respuestas acumuladas | Solo se acepta la solicitud vigente de ese administrador y chat. Pulsar dos botones o repetir una confirmación no repite la acción. |
| Protecciones de reemplazo | Sistema, cuentas administrativas/consola, tipo distinto, cuota de GIGAS y TEST programado quedan excluidos del reemplazo automático. |
| Eliminación y edición SSH | Se comprueba el resultado y se evita anunciar éxito si falló. Eliminar requiere confirmación. |
| Renovar/bloquear TOKEN/HWID | Se conserva su API; las operaciones del bot se serializan con altas y reemplazos. |
| Generación Bash→Python | Se conservan los dólares de `awk`; no se expanden como parámetros del instalador. Se quitaron cuatro `local` inválidos del menú local. |
| Despliegue | Valida antes de escribir, respalda, regenera el runtime y reinicia exclusivamente el bot que estaba activo. |
| Reversión | Restaura archivos anteriores del bot; rechaza respaldos alterados, rutas ajenas y cambios posteriores que podrían sobrescribirse. |
| Informes y servicios secundarios | Se revisaron. Se preservó el comportamiento de backup general, optimización, reinicio SSH y demás informes; no se probaron esas acciones sobre servicios reales. Ver hallazgos pendientes abajo. |

## Pruebas ejecutadas

38 pruebas del bot cubren el fallo anterior, altas SSH/TEST, errores de creación y contraseña, metacaracteres enviados por stdin, HWID de 3/32/33/128 caracteres, entradas inválidas, backend ausente/fallido, duplicados reales y aparentes, permisos, reemplazo, cancelación, repetición, caducidad, cambios de identidad/estado y protección de cuentas especiales.

11 pruebas del instalador cubren preparación sin cambios, actualización de ambas copias y runtime, conservación de configuración, bot detenido, error de reinicio y recuperación, reversión manual, respaldo alterado, rutas inesperadas, cambios posteriores y `/bin → /usr/bin` de Ubuntu.

Para repetir desde el paquete, usando Python 3 y Bash:

```bash
python3 test_bot.py
python3 tests/test_patch_installer.py
```

El archivo `baseline_bot_admin_vps` es exclusivamente una referencia para reproducir el defecto antiguo; el instalador solo toma `bot_admin_vps` como módulo nuevo.

## Límites y hallazgos pendientes

- Se usaron dobles de prueba de Telegram, Linux y systemd. No se verificó una conversación real de Telegram, una activación en la VPS ni conectividad de clientes desde este entorno.
- El backend conserva la resolución numérica de `getent`: algunos identificadores solo numéricos pueden producir un falso duplicado por UID. El bot no ofrece borrar una cuenta distinta por esa respuesta; corregir el backend requiere otro cambio fuera del alcance solicitado.
- La confirmación no es una transacción atómica con todos los programas del sistema. Se revalida el estado y se serializan operaciones del bot; herramientas externas no comparten ese bloqueo.
- Si la cuenta anterior se eliminó y la nueva alta falla, se informa el estado y la ruta de respaldo. La recuperación de esa cuenta es manual. La reversión del instalador restaura el bot, no las cuentas de clientes.
- Backup general, limpieza de caché y reinicio SSH tenían mensajes que no siempre comprueban el resultado. Permanecen documentados para una revisión específica; no forman parte de la corrección de cuentas. Los contadores online también requieren contrastarse con procesos reales antes de considerarlos una medición exacta.
- No se atribuye a este parche una mejora de velocidad, cambios de licencias, protección de red ni modificaciones de protocolos.
