# N3N3-IA-PRO v7.11 + Manager v3.55 — Restauración Rufus

Entrega del 10 de septiembre de 2026. Base: N3N3-IA-PRO v7.10 y Manager v3.54 completos, con la reparación previa de WhatsApp v4.51.

## Causa del rechazo

El backup ADMRufu suministrado contiene 23 HWID vigentes y una cuenta SSH vencida el 04/09/2026. La opción Backup [21] de v7.10 sólo procesaba el objeto `ssh`: omitía esa cuenta vencida, ignoraba los 23 registros `hwid` y devolvía el error genérico de formato incompatible.

## Corrección

- Se reconocen objetos `ssh` y `hwid`, juntos o por separado. La vista previa y el resumen diferencian ambos tipos.
- HWID clásico: conserva el identificador completo (3 a 32 caracteres), toma `id` como alias y conserva `expira`. Si no existe contraseña explícita, usa el propio HWID, como el módulo nativo de N3N3. Si no existe límite en el backup, usa una conexión.
- Se registran la cuenta Linux, el comentario `hwid,alias`, la contraseña en `senha`, el límite en `usuarios.db` y la fila correspondiente en `User-HWID`.
- La fecha comercial original se mantiene. Linux y la base nativa `User-HWID` guardan la fecha técnica del día siguiente, igual que `usuarios_token_hwid`.
- Los registros vencidos o inválidos se omiten con su motivo. Un JSON reconocido con cero cuentas importables se informa como compatible sin cuentas vigentes, sin intentar restaurar.
- Las cuentas existentes se omiten por defecto. El administrador puede elegir actualizar las del mismo tipo; las cuentas protegidas y las coincidencias con otro tipo se conservan.
- El respaldo previo incluye ahora `User-HWID`. Los respaldos y planes usan nombres únicos y permisos privados. Un error al respaldar detiene la aplicación.
- Se comprueba el resultado de los comandos y del guardado de bases. Ante un fallo se informa restauración parcial, con su reporte y respaldo previo.
- El importador genérico avisa cuando encuentra HWID y dirige a Backup [21], para evitar crearlos como SSH comunes.
- El verificador de actualización comprueba la marca del importador corregido, además de la versión.

El archivo suministrado usa HWID de 16 caracteres. Este importador cubre HWID clásicos de hasta 32 caracteres; los identificadores más largos se omiten con un aviso y no se recortan. La función existente de HWID largo en N3N3 conserva su funcionamiento.

## Paquetes completos

| Componente | Versión |
|---|---|
| N3N3-IA-PRO | v7.11 |
| Manager | v3.55 |
| WhatsApp | v4.51, conservado |
| Claro integrado | v1.18, conservado |

El Manager contiene exactamente la misma versión del script en `bundle/`, `n3n3_bundle.zip` y `server/n3n3_bundle.zip`. Cada ZIP entregado contiene una carpeta principal; para subir a los repositorios actuales de GitHub, se sube el **contenido** de esa carpeta a la raíz del repositorio correspondiente, respetando las rutas originales.

## Actualización y uso

1. Actualizar el repositorio/paquete del Manager con el contenido completo. En la instalación existente, ejecutar `bash update_manager.sh` desde la carpeta del paquete, como en la entrega anterior.
2. Actualizar N3N3-IA-PRO en la VPS mediante su procedimiento habitual. Actualizar el Manager prepara los archivos de distribución; la VPS debe recibir también el nuevo importador.
3. Comprobar que el script muestre **v7.11** y entrar en **Backup → [21] Restaurar backup Rufus**.
4. Elegir el archivo `.admrufu` detectado o pegar su ruta. Para la muestra recibida, la vista previa al 10/09/2026 debe mostrar **23 HWID válidos, 0 SSH válidos y 1 omitido por vencimiento**. Si alguna cuenta ya existe, se indicará por separado.
5. Confirmar la restauración. Revisar el resumen y después el listado nativo de usuarios HWID. La cuenta SSH vencida permanece omitida: no se le agregan días automáticamente.

Para validar el archivo sin aplicar cambios a cuentas:

```bash
sudo bash /bin/import_multi_script_backup --rufu-validate '/root/tu_backup.admrufu'
```

Reemplazar `/root/tu_backup.admrufu` por la ruta real. Los nombres con `:` o `_` son aceptados y no es necesario renombrar el archivo.

## Verificación realizada

- Reproducción del error con el parser original: 0 válidos, 1 omitido, sólo 1 registro leído.
- Parser corregido con la muestra real: 23 válidos, 1 omitido y 24 registros leídos; identificadores, alias y fechas comprobados.
- 26 pruebas automatizadas: formatos JSON, fechas, SSH, HWID, identificadores numéricos, contraseñas, permisos de archivos, validación sin altas, restauración, repetición, actualización elegida, colisión de tipos, cancelación y fallos de respaldo/creación/contraseña.
- Las pruebas ejecutan el parser y el flujo Bash sobre archivos temporales, con comandos de cuentas Linux simulados. No verifican una conexión SSH/HTTP Custom en una VPS real.
- Comprobación de sintaxis, alcance de cambios, validador de release, igualdad de las copias e integridad de los ZIP.

Se incluyen los tests y su resultado. El backup privado recibido se usa para la prueba, pero queda fuera de los paquetes destinados a GitHub.
