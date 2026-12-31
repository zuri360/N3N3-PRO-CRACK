# V-5.07 - MINI BANNER EN CADA CONEXION

- El mini banner POPUP PRO ahora se muestra en cada conexión nueva.
- Se eliminó el bloqueo por tiempo que evitaba repetir el banner si el mismo usuario/IP reconectaba rápido.
- Para evitar duplicados, se deja un solo hook PAM: account optional pam_exec.so stdout.
- Se desactiva el fallback profile por defecto al habilitar el Popup, porque HTTP Custom ya confirmó que recibe el mensaje por PAM.
- No se tocaron puertos, UFW, iptables, usuarios, bots, backups, HWID/TOKEN, CheckUser, redirección ni el resto del código.
