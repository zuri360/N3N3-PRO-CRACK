# V-4.77 — Importador Multi-Script + Optimizar VPS Plus seguro

Cambios aplicados sin tocar bots, tráfico, usuarios por GB, HWID/TOKEN ni Manager.

## Optimizar VPS
- Se amplió la opción existente `[22] OPTIMIZAR VPS`.
- Se mantiene la reparación/actualización Ubuntu-Debian agregada en V-4.76.
- Se agregó TCP Speed seguro por sysctl.
- Se agregó BBR nativo seguro si el kernel actual lo soporta.
- No instala kernels viejos ni BBR Plus externo para evitar romper VPS modernas.
- Se agregó estado TCP/BBR, desactivar ajustes N3N3, limpiar RAM, limpiar paquetes, reparar sources, ver puertos activos y reiniciar servicios principales.

## Backup y restauración
- Se agregó opción `[20] Importar Multi-Script` dentro de `[15] BACKUP Y RESTAURACION`.
- Compatible para detectar/convertir/importar usuarios desde VPS-MX / LACASITA.
- Compatible para detectar/convertir/importar backups ADMRufu `.ADMRufu`.
- Copia segura de archivos V2Ray externos para revisión, sin mezclar config automáticamente.
- Enlaza con el importador ChumoGH Plus ya existente.
- Hace respaldo previo antes de importar usuarios.
- No borra ni pisa usuarios existentes: los omite.

## Archivos agregados/modificados
- Modulos/optimizar_vps
- Modulos/import_multi_script_backup
- Modulos/userbackup
- Install/list
- Archivos de versión V-4.77
