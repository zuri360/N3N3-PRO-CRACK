# V-4.15 - CHECKUSER CON DOMINIO-PANEL NUEVO

Cambios aplicados:

- Agregada nueva opción dentro de `[20] MENU CHECKUSER`.
- Nueva opción `[02] CHECKUSER CON DOMINIO-PANEL NUEVO`.
- Instalador integrado dentro del script N3N3-IA-PRO.
- No depende del instalador externo de Dropbox.
- No descarga el instalador desde otro repositorio.
- Crea servicio interno `n3n3-checkuser-ssl.service` en HTTP local `127.0.0.1:2054`.
- Configura Nginx como proxy SSL en puerto externo `2053`.
- Genera/usa certificado Let's Encrypt para el subdominio ingresado.
- Guarda configuración en `/etc/N3N3/checkuser_ssl/config`.
- Mantiene la opción `[01] CHECKUSER APP PERSONALIZADA 2052` sin modificar.
- No se tocaron usuarios, licencias, backups, BadVPN, menú principal ni Manager.
