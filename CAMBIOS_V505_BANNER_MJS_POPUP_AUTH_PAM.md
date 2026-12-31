# V-5.05 - BANNER MJS / POPUP AUTH PAM

- Se mantiene la ventana emergente de actualización disponible: opción 1 instalar / opción 2 más tarde.
- No se quitó el popup de actualización.
- Se renombró [18] BANNER a [18] BANNER MJS/CONEXION.
- El submenú ahora diferencia Banner MJS clásico y Popup Conexión PRO.
- Popup Conexión PRO ahora se engancha en PAM AUTH/ACCOUNT/SESSION con pam_exec stdout.
- Esto apunta a conexiones HTTP Custom/OpenSSH donde no se abre shell interactiva y no corre /etc/profile.d.
- Mantiene fallback por profile para conexiones SSH normales.
- No abre puertos, no toca UFW/iptables, no descarga nada.
- Al habilitar, activa UsePAM yes si OpenSSH lo tiene desactivado y recarga SSH de forma segura.
- Se actualizó verificador/autoimpacto para detectar el nuevo banner AUTH/PAM.
- No se tocaron usuarios, bots, backups, HWID/TOKEN, CheckUser, redirección ni lógica de tráfico.
