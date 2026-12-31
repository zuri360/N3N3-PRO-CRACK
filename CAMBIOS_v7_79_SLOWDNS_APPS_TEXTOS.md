# Core v7.79 - SlowDNS para apps: preguntas y datos mas claros

## Por que
En [09] SLOWDNS PARA APPS el script pedia primero "Dominio de apps (zona NS)" y despues
"Nombre NS que anuncia el server (-ns-name)". Es facil cargarlos al reves: en el primero va el
NS (el que se escribe en la app y en el panel) y en el segundo el dominio del registro A.

## Que cambia
- [01] INSTALAR y [03] CAMBIAR NS/DESTINO preguntan "NS de apps, el que va en la app" y
  "Dominio que apunta a la IP de esta VPS (registro A)".
- [02] VER DATOS muestra "NS de apps (va en la app)" y "Dominio de VPS (apunta a la IP)", y
  agrega la linea para el Puente SlowDNS: el NS apunta a la pagina del puente.

## Alcance
- Solo textos en `Modulos/n3n3_slowdns`. No cambia la configuracion guardada, el motor, las
  claves ni los servicios. HTTP Custom no se toca.
