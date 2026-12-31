# Operación y alcance de Limpieza segura v7.28

## Comandos de consulta y menú
```sh
python3 -I /bin/n3n3_cleanup --preview
python3 -I /bin/n3n3_cleanup --menu
```
`--preview` es también el modo predeterminado. `--menu` analiza y pide LIMPIAR antes de borrar.
Se requiere root. No acepta rutas de borrado ni un directorio raíz alternativo por CLI.
El modo `--auto --report ...` es interno del actualizador y rechaza informes incompletos, de otra versión, de más de una hora, futuros o distintos de un informe individual de actualización.
No debe forzarse este modo creando informes artificiales.

## Lista permitida de residuos
La implementación está en `Modulos/n3n3_cleanup`, con espejo en `n3n3_cleanup`.
Busca familias exactas, no hace un recorrido general de todo el sistema.

| Familia | Ubicación y condición | Retención |
|---|---|---|
| Base de usuarios | `/root/usuarios.db.backup.YYYYmmdd-HHMMSS`; fuente y último respaldo verificables | Último respaldo por fecha del nombre |
| CheckUser | `/var/lib/n3n3-ia-pro/checkuser_refresh/<runtime>_<fecha>_<id>.py.bak` y `.py.json`; metadatos y hash correctos | Último par por runtime, estado actual coincidente |
| WhatsApp | `/root/n3n3-whatsapp-bot-backups/<fecha>-<id>/`; manifiesto propio versión v4.54, archivos exactos y hashes válidos | Última cobertura recuperable por objetivo; retiene generaciones incrementales necesarias |
| APT | Archivos `.deb` directos de `/var/cache/apt/archives`, sin uso y lock POSIX obtenido | No toca `partial/`, lock ni paquetes instalados |
| Temporales | Nombres exactos del instalador en `/tmp`, archivos regulares privados mayores de 24 h | Recientes, en uso, desconocidos y directorios conservados |
| Logs propios | Familias `update_installer`, `update_impact`, `update_safety`, `install_steps`, `optimizar_vps` en `/var/log/n3n3-ia-pro` | Más de 30 días y fuera de los últimos 10 de cada familia/extensión; `latest` intacto |

No hay retención destructiva sobre copias manuales/nube/Rufus/clones, copias de configuración desconocidas, otros bots, instalaciones del Manager, backends, kernels, repositorios, cachés de navegadores ni registros del sistema.
Por ello puede quedar espacio ocupado legítimamente por esos archivos. No se promete recuperar una cantidad fija ni eliminar todo archivo que no se utilice.

## Protección de datos
El módulo usa descriptores de directorio y O_NOFOLLOW; rechaza enlaces simbólicos, hardlinks, archivos especiales, propietarios ajenos y directorios inseguros. No ejecuta comandos del sistema ni sigue datos de un manifiesto para borrar rutas arbitrarias.
Inspecciona `/proc` y no inicia el borrado cuando no puede comprobar los archivos en uso.
Obtiene bloqueos de limpieza, APT, actualización WhatsApp y actualización CheckUser. Si una categoría está ocupada, la omite sin interrumpir el servicio.
Revalida archivo, respaldo conservado y estado activo antes de eliminar. Si el usuario confirmó una vista previa, un archivo nuevo/cambiado no queda automáticamente autorizado.
Las carpetas de snapshots solo se retiran cuando tienen exactamente los elementos conocidos, verificados y ya obsoletos; no utiliza borrado recursivo general.

Los archivos eliminados no van a papelera: la copia más reciente y los archivos protegidos se conservan. Revisar la vista previa antes de confirmar una limpieza manual.
Las advertencias identifican grupos omitidos, no su contenido secreto.
