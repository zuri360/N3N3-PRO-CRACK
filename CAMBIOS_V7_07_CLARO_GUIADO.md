# Claro v1.16 — activación guiada

Entrega: N3N3-IA-PRO v7.07, Manager v3.51 y MiniScript N3N3-CLARO-PRO v1.16.

## Vista y accesos

El menú común mantiene sus números y coloca `[01] BHTTP` y `[09] CUSTOM HCR`
juntos en la primera fila. En teléfonos usa una columna; en terminales anchas,
dos columnas. Los textos largos se reparten en varias líneas del cuadro.
Las opciones `[06] ACTUALIZAR MOTOR` y `[10] COMPROBAR / ACTUALIZAR` permanecen.
El componente integrado abre este mismo menú después de validar su autorización.

## Activar BHTTP

1. Entrar a `[01] BHTTP / PUERTO 8080` y `[01] ACTIVAR BHTTP`.
2. Presionar ENTER en puerto para elegir **8080** o escribir otro puerto libre.
3. ENTER conserva SSL desactivado, respuesta `N3N3-CLARO`, SSH-only desactivado
   y buffer de 32768 bytes, como en la creación anterior de puertos.
4. Se comprueba que el servicio haya quedado escuchando.
5. La guía ofrece continuar en `[05] UDP GATEWAY`; ENTER acepta.

Si ese puerto ya tiene configuración propia, se conserva completa. Si está
activo, la guía lo reutiliza sin reiniciarlo. Los destinos SSH/OpenVPN/SOCKS,
parámetros BHTTP, certificados y ajustes avanzados existentes se conservan.

## Activar Custom HCR

1. Entrar a `[09] CUSTOM HCR / 8880` y `[01] ACTIVAR HCR`.
2. ENTER elige **8880** para una instalación nueva. Si había HCR instalado,
   se ofrece su puerto actual, aunque sea distinto.
3. ENTER conserva transporte, frame y poll mostrados. Una instalación nueva usa
   el perfil OPTIMIZADO existente: plain, frame 4000, poll 3s. No cambia el perfil
   de una instalación previa, incluido TURBO o un perfil personalizado.
4. Se confirma el listener y se ofrece activar UDP Gateway.

El destino de HCR sigue siendo `127.0.0.1:22`. Su binario y ambos perfiles de
rendimiento conservan los mismos valores. Una guía sobre HCR ya activo y sin
cambios no reinicia sus conexiones. Si un cambio falla al iniciar, se restauran
la configuración, unidad y binario anteriores; el resultado se informa en pantalla.
El HCR distribuido sigue requiriendo amd64, igual que en la versión previa.

## UDP Gateway

ENTER elige **7400** y ENTER confirma la activación. Las métricas eligen un puerto
local libre a partir de 9091. Los límites, buffers y tiempos del gateway conservan
sus valores anteriores. Si ya existe configuración, se conserva, incluso una
dirección LISTEN personalizada. Si ya está activo, se reutiliza sin reiniciarlo.

El gateway recibe el túnel de los clientes por **TCP 7400** y transporta datagramas
UDP. No se cambia este funcionamiento ni se sustituye por un listener UDP.

## Puertos ocupados

La guía identifica los procesos y unidades del socket real. Antes de detener una
aplicación pide confirmación, con **No** por defecto; muestra que se interrumpirán
sus conexiones. Con autorización detiene y deshabilita su unidad y sus sockets
de activación. Para un proceso independiente envía TERM. No hace un KILL forzoso.
Si cambia el dueño del puerto durante la confirmación, cancela y pide revisarlo.

No libera automáticamente SSH, Dropbear, el Manager ni la sesión de administración:
en esos casos se elige otro puerto para conservar el acceso. Sin identificación
fiable o si el servicio sigue ocupando el puerto, se cancela la activación.
Los instaladores nuevos preparan los motores sin abrir 80/443 ni liberar puertos
en bloque. No se editan reglas de firewall, NAT, redirecciones ni la configuración SSH.

## Inicio automático y revisión de puertos

Al activar un componente se habilita su arranque con systemd. Se mantienen
`Restart=always`, espera de 3 segundos y los límites propios de cada motor.
Un temporizador compartido, `n3n3-claro-watchdog.timer`, revisa listeners cada
60 segundos; al arrancar la máquina espera 90 segundos antes de su primera revisión.

Solo supervisa servicios propios registrados y habilitados. Tras dos revisiones
sin listener solicita reiniciar únicamente el servicio afectado. Espera al menos
180 segundos entre intentos. Si otro proceso ocupa el puerto, registra el conflicto
y deja la intervención al administrador. No cierra ese proceso ni cambia de puerto.

La revisión consulta sockets en escucha y el estado systemd, sin analizar tráfico
ni recorrer conexiones de usuarios. Su proceso tiene Nice=10, CPUQuota=10%, máximo
64 MiB de memoria y 25 segundos de ejecución por revisión. Son límites configurados;
el consumo real depende de la VPS. La recuperación no garantiza disponibilidad
cuando faltan recursos o la red/proveedor interrumpe el acceso.

`[02] SERVICIOS` permite iniciar, detener, reiniciar y ver el registro de recuperaciones.
Detener desde el menú quita tanto la supervisión como el autoarranque del componente.
Una unidad deshabilitada por el control de licencia tampoco se reactiva. Desde consola,
una parada persistente se hace con `systemctl disable --now NOMBRE.service`.
Los motores tienen reinicio; no se envían señales de reload que no soportan.

Actualizar una VPS ya operativa incorpora al supervisor solo listeners activos y
habilitados. Las unidades detenidas previamente permanecen detenidas. El acceso
integrado sincroniza el menú incluido cuando corresponde, sin reemplazar una release
Claro posterior que ya haya llegado por el canal del Manager.

## Actualización y distribución

1. Actualizar el Manager con el completo v3.51 mediante su actualización desde ZIP
   local o su repositorio habitual. Conserva base de datos, claves, bot y configuración.
2. Distribuir N3N3 v7.07 a través del bundle del Manager y el actualizador normal de N3N3.
3. Publicar el contenido del MiniScript v1.16 en la raíz del repositorio privado Claro,
   junto con VERSION y UPDATE_MANIFEST.sha256. No se requiere ningún archivo extra
   fuera de los que ya admite el canal de actualización v1.15.
4. En el Manager, usar el canal Claro: buscar versión y sincronizar. Los clientes
   MiniScript e integrado pueden instalar la misma release desde la opción `[10]`.

El completo del Manager ya contiene Claro v1.16. Si GitHub aún contiene una release
anterior, publicar también el nuevo MiniScript para que ambas fuentes coincidan.
El token de GitHub continúa solamente en el Manager. No se modifican autorizaciones
N3PC/CLR, HWID, ventas, usuarios, seguridad IA ni el resto de módulos del script.

## Validación y alcance

Se ejecutan pruebas de control en directorios temporales con systemd/sockets simulados:
valores predeterminados, archivos existentes, cancelación/EOF, conflictos y confirmación,
protección del acceso administrativo, PID exacto, recuperación selectiva, cooldown,
parada manual y licencia deshabilitada, reversión HCR y anchos de teléfono/PC.
Se comprueban sintaxis, manifiestos, consistencia del bundle y SHA-256 de los ZIP.
Estas pruebas no son una prueba de velocidad ni una prueba de carga en tu VPS.
