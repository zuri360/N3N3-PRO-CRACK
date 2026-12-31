# N3N3-IA-PRO v7.10 + Manager v3.54

Paquetes completos del 9 de septiembre de 2026, continuando desde N3N3 v7.09 y Manager v3.53. Incluyen la reparación del bot WhatsApp v4.51 y su aplicación a los bots que ya están instalados.

## Versiones incluidas

| Componente | Versión |
|---|---|
| N3N3-IA-PRO | v7.10 |
| Manager | v3.54 |
| Bot WhatsApp | v4.51 |
| Bot Admin Telegram | v1.3, sin cambios |
| Claro | v1.18, sin cambios |

## Reparación integrada

- Creación de usuarios: diferencia una cuenta existente de un error al consultar el sistema y comprueba los comandos antes de informar éxito.
- Renovaciones, contraseñas, límites y vencimientos: comprueba los resultados y mantiene el registro del bot sincronizado.
- Ventas, créditos y pagos: coordinación entre procesos, protección ante confirmaciones duplicadas y comprobación de la relación entre pago y venta.
- Administración: identidad exacta y comprobación del propietario de las cuentas de revendedores.
- Perfiles: configuración, QR y sesión correspondientes al bot elegido; salida de asistentes con `menu` o `cancelar`.
- Consola: selección correcta de ventas, guardado de configuración y operaciones limitadas al bot seleccionado.
- Actualizador: conserva el error del instalador y del refresco; si una parte queda pendiente, muestra actualización parcial con el registro correspondiente.

Las doce copias canónicas de los tres módulos WhatsApp incluyen el mismo arreglo. El Manager incorpora el mismo N3N3 completo en su carpeta `bundle/` y en sus dos ZIP internos.

## Actualización del bot existente

La actualización habitual incorpora un auxiliar que extrae el código del bot desde el módulo ya descargado, valida su integridad y actualiza solamente los runtimes WhatsApp instalados. Si no existe ningún bot instalado, no instala dependencias ni inicia servicios.

Antes de cambiar el runtime verifica los destinos, la configuración y la identidad de las sesiones. Guarda respaldo y reinicia únicamente las unidades WhatsApp activas afectadas. Las unidades inactivas permanecen inactivas. No elimina sesiones ni modifica el autoarranque.

Si hay un bot ejecutándose fuera de las unidades reconocidas, una identidad ambigua o módulos incompletos, conserva el runtime anterior e informa que queda pendiente la reparación. La comprobación posterior verifica el código efectivo del bot, no solamente la versión del módulo descargado.

Para comprobar sin aplicar cambios:

```bash
sudo python3 /bin/n3n3_whatsapp_refresh --check
```

Para aplicar nuevamente el refresco del bot:

```bash
sudo python3 /bin/n3n3_whatsapp_refresh
```

Para consultar si el runtime coincide con el arreglo:

```bash
sudo python3 /bin/n3n3_whatsapp_refresh --status
```

El auxiliar imprime el directorio de respaldo y el comando de recuperación. La recuperación restaura el código del bot; conserva las ventas registradas posteriormente.

## Instalación y GitHub

Ambos ZIP son completos. Se conserva la estructura de instalación y actualización de la entrega anterior. Actualizá el Manager con su paquete completo y luego actualizá las VPS N3N3 por el procedimiento habitual. Actualizar únicamente el Manager no modifica automáticamente el código que ya está instalado en cada VPS.

Cada ZIP contiene una carpeta principal. Para continuar usando las URL actuales de GitHub, subí el contenido de esa carpeta a la raíz del repositorio correspondiente, conservando las rutas `install_manager.sh`, `update_manager.sh`, `Modulos/`, `Install/` y las demás que correspondan a cada proyecto.

## Validación y alcance

La reparación v4.51 aprobó 201 pruebas automáticas aisladas; los informes de esa auditoría se incluyen como antecedente. Esta entrega verifica adicionalmente el auxiliar de actualización y recuperación, los puntos de integración, la conservación del refresco de Telegram, sintaxis y empaquetado completo.

La comparación contra la base limita los cambios a WhatsApp, su distribución y los metadatos de esta versión. El código de Telegram, los protocolos, las redirecciones y el componente firmado Claro permanecen idénticos a la base. No se actualizaron dependencias de WhatsApp.

Las pruebas no conectaron una cuenta real de WhatsApp ni enviaron mensajes, pagos o comandos a una VPS de producción. La vinculación y el intercambio desde un teléfono deberán comprobarse en la instalación del cliente.
