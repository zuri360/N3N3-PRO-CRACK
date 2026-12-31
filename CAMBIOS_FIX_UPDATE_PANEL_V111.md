# Fix actualización panel V-1.11

- El actualizador fuerza la escritura de versión en /bin/versao, /etc/SSHPlus/version, /etc/SSHPlus/version_info y /home/sshplus.
- Fuerza descarga crítica de menu, attscript, verifatt, versao y submenús después de actualizar.
- Limpia /tmp/att y /tmp/sshplus_remote_version_cache para que el panel no siga mostrando versión vieja.
- Crea enlaces seguros para menu evitando borrar /bin/menu en sistemas usrmerge.
- Encabezado abreviado: VER + UPD.
