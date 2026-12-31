# N3N3-IA-PRO v7.19: actualización y diagnóstico

Esta revisión modifica el proceso de instalación y actualización. Su objetivo es reducir trabajo innecesario en VPS con pocos recursos, conservar las conexiones durante una actualización del script y dejar información útil cuando una etapa falla.

## Qué cambia al actualizar

El instalador identifica si existe una instalación anterior antes de crear archivos y transmite ese modo a las etapas siguientes. Volver a pegar el instalador sobre una VPS que ya tiene N3N3 se trata como actualización.

- **Dependencias completas:** continúa con el script sin ejecutar instalación o reparación de paquetes con APT/DPKG ni actualización de PIP.
- **Dependencias faltantes:** las reúne en una instalación de los paquetes necesarios. Sólo actualiza el índice APT cuando hace falta y evita repetir esa consulta dentro de la misma ejecución. No realiza una actualización general del sistema operativo.
- **APT ocupado:** si faltan dependencias y otra instalación está trabajando, informa el problema para reintentar cuando termine. No borra los archivos de bloqueo ni interrumpe una transacción DPKG.
- **Recursos:** registra memoria, swap y espacio de las particiones relevantes. Si detecta espacio libre insuficiente, detiene la etapa con un mensaje. Esto ayuda a diagnosticar; no garantiza que una VPS sin memoria suficiente pueda completar cualquier instalación.
- **Errores:** conserva el código de salida y el registro de la etapa. Un fallo de instalación ya no debe continuar hasta una pantalla de actualización terminada.

La actualización general de Debian/Ubuntu debe hacerse desde la opción específica del sistema operativo o mediante el mantenimiento que decida el administrador. Estar al día en paquetes y tener todas las dependencias del script son comprobaciones distintas.

## Servicios y datos existentes

Al actualizar, la instalación de módulos conserva la configuración SSH, la configuración Apache y la zona horaria. No reinicia SSH, cron ni Apache como parte de la rutina de actualización, ni cierra las sesiones `screen` existentes. También conserva el contenido de `/etc/autostart` y las tareas de cron ajenas al script; integra las entradas propias faltantes sin duplicarlas.

CheckUser que ya está activo continúa funcionando. Sólo intenta recuperar su servicio si estaba funcionando antes de la actualización y se detuvo. Un CheckUser previamente desactivado no se activa por esta rutina.

Estas modificaciones no cambian las cuentas SSH, TOKEN, HWID, sus claves, alias, límites o vencimientos, ni la lógica comercial de los bots. La instalación inicial conserva sus pasos de configuración necesarios.

## Descarga de archivos

Las descargas relevantes del actualizador tienen reintentos y tiempos de espera acotados. Un archivo se descarga a un temporal y se reemplaza después de verificar la descarga; se rechazan respuestas vacías y páginas HTML de error. Los instaladores Bash se verifican antes de ejecutarse.

Si falla un módulo requerido, la instalación devuelve error y no confirma la nueva versión. Si falla un módulo opcional, conserva el archivo anterior cuando existe y muestra un aviso para revisión. No se borran los módulos anteriores antes de saber si se descargó su reemplazo.

Esto no equivale a una restauración completa de toda la instalación ante cualquier fallo: si una etapa falla, revisá su registro y corregí la causa antes de reintentar.

## Red y firewall

La VPS cliente inicia las conexiones de descarga:

| Destino | Puerto de destino habitual | Dirección desde la VPS cliente |
|---|---:|---|
| Manager N3N3 | TCP 8088, o el configurado en su URL | Saliente |
| GitHub mediante HTTPS | TCP 443 | Saliente |
| Repositorios del sistema, si faltan dependencias | Según sus URLs HTTP/HTTPS | Saliente |

Abrir el puerto 8088 **de entrada en la VPS cliente** no habilita las descargas hacia el Manager. El actualizador no activa UFW ni agrega reglas de entrada durante una actualización. Una política saliente restrictiva o un filtro del proveedor requiere revisar el destino y el puerto concretos.

La consulta de conectividad diferencia errores de DNS, conexión, tiempo de espera y certificado. Una demora o un timeout no demuestran por sí solos que el firewall sea la causa; también pueden intervenir la ruta, el proveedor, el servidor de descarga o los recursos de la VPS.

## Registros disponibles

Los registros se conservan en `/var/log/n3n3-ia-pro/`. Según la vía de actualización y la versión de origen, pueden aparecer:

- `install_steps_*.log`: etapas del instalador, dependencias, memoria, swap, disco y resultado de comandos.
- `update_*.log`: ejecución del actualizador y comprobaciones de impacto.
- `install_modules*.log` o `preflight*.log`: registros compatibles de otras etapas o versiones.

También se reconoce `/tmp/n3n3_install_modules.log` cuando existe; al estar en temporales, puede desaparecer tras reiniciar o limpiar la VPS.

Las marcas `ETAPA` permiten ubicar el último paso alcanzado. Llegar al 70 % no identifica por sí solo el problema: hace falta comparar esa etapa con su error y con el estado del sistema.

## Generar un diagnóstico en la VPS afectada

El paquete incluye `diagnostico_actualizacion.sh`. Copialo a la VPS y ejecutalo como root desde la carpeta en la que lo guardaste:

```bash
bash diagnostico_actualizacion.sh
```

El comando indica la ruta del TXT generado, con un nombre como `/root/N3N3_DIAGNOSTICO_ACTUALIZACION_FECHA_HORA_PID.txt`. Crea un archivo privado nuevo; no sobrescribe informes anteriores.

El informe reúne recursos, versiones, procesos y bloqueos de paquetes, estado de servicios, últimas etapas disponibles y posibles eventos recientes del kernel por falta de memoria o problemas de disco. La única consulta de red del diagnóstico es una petición `/health` al Manager, sin enviar la licencia ni autenticación. No instala paquetes, cambia reglas de firewall ni reinicia servicios.

El recolector omite líneas con posibles credenciales, parámetros privados de URLs, configuraciones completas y bases de usuarios. Revisá el TXT antes de compartirlo. Para diagnosticar un corte, conviene ejecutarlo después de recuperar el acceso y antes de otro intento, para conservar el contexto del fallo.

## Validación y límite de la reparación

Se probaron los flujos con archivos temporales, respuestas de red y comandos del sistema simulados: dependencias completas o faltantes, errores APT, descargas incompletas, conservación de servicios y cron, propagación de errores y generación del diagnóstico.

La VPS del cliente que se interrumpe todavía requiere diagnóstico. No se confirmó que el corte sea por falta de memoria, firewall o proveedor. Que el acceso vuelva al cabo de un minuto es un síntoma útil, pero no alcanza para atribuir una causa ni para garantizar que estos cambios resuelvan ese caso concreto.
