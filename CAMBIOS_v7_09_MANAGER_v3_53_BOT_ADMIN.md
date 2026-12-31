# N3N3-IA-PRO v7.09 / Manager v3.53

Entrega completa del 8 de septiembre de 2026. Incluye Bot Admin VPS v1.3 con la corrección SSH/TOKEN/HWID del parche anterior. Protocolo Claro conserva su versión v1.18 y sus archivos firmados.

## Corrección integrada

El Bot Admin confundía la salida «(sin salida)» de una consulta fallida con una cuenta existente. Ahora comprueba el nombre Linux exacto y el resultado de cada paso de creación. Acepta HWID clásico o largo conservando su contenido, y ofrece eliminar y crear nuevamente una cuenta realmente existente mediante confirmación explícita, cancelación y respaldo previo.

Se mantienen los administradores autorizados, el TOKEN del bot y la API existente para TOKEN/HWID. El respaldo antes de reemplazar cuentas se guarda en `/root/SSHPLUS_BACKUPS/bot_admin/`. Las cuentas protegidas, los TEST programados del panel y los clientes por cuota deben gestionarse desde sus módulos correspondientes.

## Actualización del bot instalado

Los verificadores normal y de respaldo reconocen la marca nueva del módulo y ejecutan su regeneración. El programa Python se prepara y valida antes de reemplazar el anterior. Se conserva la unidad systemd y el estado detenido si el bot estaba detenido; un bot activo se reinicia únicamente cuando cambió el programa generado. Si falla el reinicio, se intenta restaurar el programa anterior y se informa el error.

Las entradas de instalación para amd64 y arm64 incluyen la lista de módulos actual también en su respaldo embebido. El Manager distribuye exactamente el mismo bundle N3N3 v7.09 tanto en su carpeta como en las dos copias comprimidas.

## Subida a GitHub

1. Descomprimí `N3N3-IA-PRO_v7_09_BOT_ADMIN_COMPLETO.zip`. Subí **el contenido de `N3N3-IA-PRO_v7_09/`** a la raíz del repositorio N3N3-IA-PRO en la rama `main`.
2. Descomprimí `N3N3-IA-PRO-MANAGER_v3_53_N3N3_v7_09_BOT_ADMIN_COMPLETO.zip`. Subí **el contenido de `N3N3-IA-PRO-MANAGER_v3_53/`** a la raíz del repositorio del Manager en `main`.
3. En la raíz del repositorio N3N3 deben quedar `N3N3-PRO`, `Install/`, `Modulos/`, `VERSION` y los demás archivos. En la del Manager deben quedar `manager.py`, `install_manager.sh`, `update_manager.sh`, `bundle/`, `n3n3_bundle.zip` y `server/`, conservando su estructura.

No subas únicamente el archivo ZIP como sustituto de esos fuentes: los instaladores consultan rutas del repositorio. Esta entrega no publica cambios en GitHub por sí misma.

## Orden de actualización

Actualizá primero el Manager a v3.53 para que publique el bundle nuevo. Después actualizá N3N3 en las VPS a v7.09 desde su aviso de actualización o el flujo habitual que usa la versión nueva. Actualizar solo el Manager no instala el arreglo en los bots que ya están ejecutándose en otras VPS.

Al terminar, `/start` en el Bot Admin debe mostrar v1.3. Una instalación sin bot configurado conserva el bot sin configurar; al activarlo se genera la versión nueva. No hace falta aplicar aparte el ZIP de prueba del bot.

## Verificación y límites

Se comprueban las versiones internas, la sintaxis Bash/Python, la igualdad de copias y la integridad de los ZIP. Las pruebas del bot y de regeneración usan cuentas, Telegram y systemd simulados; no equivalen a una prueba en la VPS del cliente.

Eliminar y crear son operaciones distintas: si la nueva alta falla después de eliminar la cuenta anterior, el bot lo indica y conserva su respaldo para recuperación manual. La reversión del programa del bot no restaura cuentas borradas. Los detalles del arreglo están en `AUDITORIA_BOT_ADMIN_v1_3.md` dentro del paquete N3N3; ese documento describe la prueba aislada previa.
