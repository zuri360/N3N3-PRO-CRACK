# V-4.78 - Fix actualización: no correr update Ubuntu/Debian en update del script

## Motivo
En V-4.77 el módulo Optimizar VPS podía ejecutarse también cuando se actualizaba N3N3-IA-PRO desde la ventana emergente o desde el menú.
Eso podía dejar la actualización esperando locks de APT/DPKG aunque el script ya estuviera instalado.

## Cambio aplicado
- El update/reparación de Ubuntu-Debian ahora corre solo en instalación limpia.
- Si se detecta N3N3 ya instalado o actualización desde popup/menú, se omite automáticamente.
- La opción manual `[22] OPTIMIZAR VPS` sigue disponible y funcionando igual.
- No se tocaron bots, tráfico, usuarios por gigas, HWID/TOKEN, Manager ni configuraciones existentes.

## Detección de actualización
Se saltea el update del sistema si existe alguno de estos indicadores:
- `N3N3_UPDATE_AUTO_INSTALLER=1`
- `N3N3_UPDATE_FROM_POPUP=1`
- `N3N3_UPDATE_FROM_MENU=1`
- `N3N3_SKIP_OS_UPDATE=1`
- `/bin/menu`, `/usr/local/bin/menu`, `/bin/versao`, `/usr/share/.plus/.plus` u otros módulos N3N3 instalados.

## Resultado
- Instalación nueva: actualiza/repara Ubuntu-Debian antes de instalar N3N3.
- Actualización del script: no toca APT/DPKG; solo actualiza N3N3-IA-PRO.
