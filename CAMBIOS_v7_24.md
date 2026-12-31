# N3N3-IA-PRO v7.24 — actualización sin conflicto de Speedtest

Base: N3N3 v7.23 y Manager v3.72. Entrega: N3N3 v7.24 + Manager v3.73.
Backend v5.55 conservado sin cambios.

## Causa verificada en la VPS
Los registros de dos intentos de actualización muestran como único paquete faltante
`speedtest-cli`. DPKG rechaza su instalación porque `/usr/bin/speedtest` pertenece
al paquete `speedtest` de Ookla 1.2.0.84-1.ea6b6773cf. El resultado es `inst_pct rc=100`.
No era un fallo de la cabecera de usuarios. La advertencia de la cuenta `_apt`
ausente no es el error de sobrescritura y no se modificó dicha cuenta.

## Corrección
Los instaladores x64, ARM64 y la copia `open.py` reconocen el proveedor oficial.
Si el paquete Ookla ya está instalado, no solicitan `speedtest-cli`.
También reconocen instalaciones directas oficiales mediante un binario ELF y una
consulta de versión de duración limitada. No ejecutan wrappers de shell para esa
comprobación. Sin Ookla, mantienen la instalación previa de `speedtest-cli`.
El resto de dependencias se sigue verificando y los errores reales de APT siguen
interrumpiendo la instalación; no se finge que un paquete está instalado.

No se eliminan paquetes, no se usa `--force-overwrite`, no se cambian repositorios
ni se dispara una actualización general del sistema como parte de este arreglo.
Se conserva la cabecera blanca en una sola fila de v7.23 con NO AUT. antes de TOTAL.
Usuarios, sesiones, limitador, CheckUser, bots, BHTTP/HCR y copias Rufus sin cambios
funcionales. Las referencias de versión y el Install/list embebido se sincronizan.

## Verificación remota realizada
Se corrigió exclusivamente `/root/Plus` descargado en la VPS, con respaldo en
`/root/n3n3-recovery-speedtest-20260924-093248/Plus.original`.
Se ejecutó la función de dependencias contra los paquetes reales de esa VPS,
bloqueando por seguridad cualquier llamada a APT durante la prueba: devolvió 0,
no necesitó APT y verificó que los archivos de usuarios y Speedtest no cambiaron.
No se ejecutó el instalador completo ni se modificó la versión instalada, que
seguía en v7.21 durante esta intervención. No se publicó en GitHub ni se actualizó
el Manager remoto. No debe confundirse esta prueba con una actualización completa.

## Publicación
Publicar los ZIP reparados en los repositorios correspondientes y actualizar el
Manager mediante el procedimiento habitual antes de volver a actualizar N3N3.
Un nuevo intento que descargue los instaladores originales de v7.22/v7.23 todavía
puede reproducir el conflicto: el ajuste local de `/root/Plus` no cambia el servidor
de distribución. Los ZIP de esta entrega incluyen el arreglo de forma permanente.
