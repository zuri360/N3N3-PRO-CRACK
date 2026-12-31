# N3N3-IA-PRO v7.14 — Bot Admin VPS v1.4

Base: N3N3 v7.13. Distribución acompañante: Manager v3.58.

## Error corregido

Al solicitar un HWID ya existente (por ejemplo, `AR-7B35`), el Bot Admin intentaba leer `/etc/SSHPlus/Exp/<HWID>` para preparar la confirmación de reemplazo. N3N3 mantiene `Exp` como un **archivo contador global de usuarios vencidos**, escrito por `uexpired` y leído por el menú. Esa lectura producía `[Errno 20] Not a directory` antes de mostrar los botones de confirmación.

## Comportamiento de esta versión

- Si `Exp` es un archivo o no existe, el bot no busca metadatos dentro de esa ruta ni crea una carpeta en su lugar.
- Si una instalación antigua usa `Exp` como directorio, se siguen leyendo y respaldando los metadatos de la cuenta seleccionada.
- Las fechas reales continúan respaldadas desde la fila del usuario en `shadow` y las bases `User-HWID` / `User-TOKEN`.
- Un cambio del contador global no invalida la confirmación de un cliente. Un cambio de sus datos o de su vencimiento sí detiene la operación para que se solicite nuevamente.
- Eliminar o recrear sigue requiriendo confirmación explícita. Cancelar conserva la cuenta. El respaldo se guarda antes de borrar.
- La eliminación SSH solo considera un archivo `Exp/<usuario>` cuando `Exp` es realmente una carpeta; conserva el contador y los archivos de otros clientes.
- Se agrega la comprobación de esta reparación al informe de impacto, conservando las comprobaciones anteriores. El informe completo pasa de 50 a 51 comprobaciones.

La corrección se aplica al Bot Admin de Telegram. Se conservan la compatibilidad Rufus, la pantalla de actualización, el informe completo y las reparaciones previas. El backend TOKEN/HWID mantiene su funcionamiento anterior.

## Actualizar y comprobar

1. Subir los contenidos de los ZIP completos a los repositorios correspondientes.
2. Actualizar el Manager a v3.58 y después N3N3 en la VPS a v7.14.
3. El actualizador regenera el código del Bot Admin y reinicia su servicio si ya estaba activo, conservando su configuración y sus administradores.
4. En Telegram, enviar `/start`: el Bot Admin debe mostrar **v1.4**.
5. En la sección administrativa HWID clásico, volver a enviar los datos. Si la cuenta ya existe, aparecerán **SÍ, ELIMINAR Y CREAR** y **CANCELAR**. Confirmar únicamente si se desea reemplazarla.

Si el bot sigue mostrando su versión anterior después de actualizar N3N3, se puede regenerar la instancia desde la VPS con:

```bash
sudo bash /bin/bot_admin_vps --refresh
```

No es necesario borrar, renombrar ni convertir `/etc/SSHPlus/Exp`.

## Validación

Se reprodujo el mismo `Errno 20` sobre el módulo v7.13 con un HWID existente y `Exp` como archivo. Después del arreglo se ejecutaron 103 pruebas: **101 aprobadas y 2 omitidas** porque requieren el backup privado original de Rufus, que no forma parte de estos adjuntos.

La suite incluye 14 regresiones de esta reparación, pruebas anteriores de cuentas, regeneración del bot, informe de impacto y restauraciones Rufus con datos de prueba. Telegram, los servicios y los comandos de cuentas Linux están simulados: no se conectó a un bot real ni se modificó una VPS. Falta confirmar el funcionamiento en la VPS del usuario.

El detalle de ejecución se incluye en `PRUEBAS_v7_14_BOT_ADMIN.txt`.
