# CAMBIOS V6.20 - FIX BACKUP OPCION 15

- Corregida la opción [15] BACKUP Y RESTAURACION del menú principal.
- Antes llamaba `userbackup` directo y podía fallar con: `command not found`.
- Ahora busca el módulo en PATH, /bin, /usr/local/sbin, /usr/local/bin y /etc/SSHPlus/Modulos/userbackup.
- Si el archivo existe sin permiso de ejecución, aplica chmod +x y lo ejecuta.
- Se mantiene el fix de módulos v6.19/v2.57 sin sufijo R.
