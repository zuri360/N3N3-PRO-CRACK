# V4.74 - IMPORTADOR CHUMOGH PLUS DIRECTO

Cambios aplicados sobre la base V-4.73 FIX TRAFICO RECUADRO.

## Nuevo
- Se agrega `Modulos/import_chumogh_plus`.
- Permite analizar, convertir y restaurar backups planos de ChumoGH Plus.
- Soporta formato HWID: `HWID:HWID:HWID:DIAS:USUARIO`.
- Soporta formato SSH comun: `USUARIO:CLAVE:LIMITE:DIAS:CLAVE`.
- Integra la restauracion al menu de Backup y Restauracion como opcion `[19] Restaurar ChumoGH Plus`.

## Seguridad
- Hace backup previo antes de modificar usuarios.
- Modo `--dry-run` para probar sin tocar nada.
- Modo `--convert-only` para generar un archivo revisable.
- Variable `OMIT_ONE_DAY=1` para omitir usuarios con 1 dia o menos.
- Variable `UPDATE_EXISTING=1` para actualizar usuarios existentes de forma controlada.

## Archivos tocados
- `Modulos/userbackup`: solo se agrego el hook/opcion del importador.
- `Modulos/import_chumogh_plus`: modulo nuevo.
- `Install/list`: se agrega el modulo al instalador.
- `Install/update_manifest`: se agrega el modulo nuevo.
- Archivos de version actualizados a V-4.74.

No se tocaron funciones de trafico, bots, redireccionamiento, CheckUser, GB ni menus principales fuera del hook de backup/restauracion.
