# Core v7.83 - SlowDNS para apps: pantalla de instalacion mas corta

La pantalla de `[09] SLOWDNS PARA APPS` -> `[01] INSTALAR` mostraba nueve lineas de explicacion y en
terminales angostas se cortaban. Ahora muestra solo los dos registros que hay que crear en el DNS:

    A  : vps.tudominio.com -> IP de la VPS
    NS : nsapp.tudominio.com -> vps.tudominio.com

No cambian las preguntas, la configuracion, el motor, las claves ni los servicios.
