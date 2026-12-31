# N3N3 v7.35 · Servicios activos abreviados y CONFIGURACIONES en dos columnas

Base exacta: N3N3 v7.34 / Manager v3.90. Entrega: N3N3 v7.35 / Manager v3.91.

## 1. Nombres cortos en SERVICIOS ACTIVOS

La línea de servicios ocupaba tres renglones en el celular. Ahora:

| Antes | Ahora |
|---|---|
| `OPT. MAXIMA` | `Opt Max` |
| `SSH` | `Ssh` |
| `DROPBEAR` | `Dropbear` |
| `BADVPN` | `BadVpn` |
| `WS` | `Ws-80al22` (el puerto real) |
| `SSL+PY` | `Ssl+Py` |
| `UDP` | `Udp` |
| `CLARO PROT` | `Bhttp/HCR` |
| `WEBREMOTE` | `WebRmt` |
| `CHECKUSER` | `Checkuser` |
| `BANNER MJS` | `BannerMjs` |
| `MANT 3Hs` | `Mant 3Hs` |
| `MONIT TRAF 2Min` | `MonTraf 2'` |
| `SEG AUTO/MAX/MON` | `Seg Auto/Max/Mon` |
| `AUTO MENU` | `AutMenu` |
| `LIMITER SSH` | `Limit Ssh` |

`Ws-80al22` sale de la redirección real: escucha en 80 y manda al 22. Con más de
una redirección activa las junta (`Ws-80al22/443al22`); sin datos queda en `Ws`.

De paso se corrigió un error de lectura heredado: al buscar el puerto se recorrían
los campos desde el final **incluyendo el primero**, que es el PID. Un proxy sin
puerto en la línea de comando hacía que se mostrara el PID como si fuera el puerto.
Ahora la búsqueda se detiene en el campo 2.

Las tildes no se usan en estos nombres a propósito: el panel las normaliza al
dibujar (`Límit` saldría igual que `Limit`), así que se escriben sin tilde.

## 2. CONFIGURACIONES en dos columnas

Antes el bloque de CONFIGURACIONES se dibujaba fila por fila con un corte fijo en
70 columnas, y en el celular caía a una sola columna mientras el menú principal
seguía en dos. Ahora se decide **junto, igual que el menú principal**.

Además, cada fila puede llevar una variante corta opcional. El orden es:

1. dos columnas con el texto completo;
2. si no entra, dos columnas con el texto corto;
3. recién entonces, una sola columna (y ahí vuelve el texto completo, porque hay
   renglón entero disponible).

Variantes cortas: `[19] CONEX / CHECKUSER`, `[20] ASISTENTE IA`,
`[21] OPTIMIZAR VPS`, `[22] UPDATE / MANAGER`, `[24] SEG IA / ANTIATAQ`, `[00] SALIR`.

Resultado medido: los dos bloques se mantienen en dos columnas hasta 52 de ancho
y caen a una columna **en el mismo punto**, que es lo que se pedía.

Las filas que no declaran variante corta —todo el menú principal— se comportan
exactamente como antes.

## 3. Lo que NO se cambió

El menú se redibuja al apretar ENTER, no en el instante del zoom. Se evaluó
hacerlo instantáneo y **se decidió no tocarlo**: obliga a cambiar cómo el menú lee
la opción tipeada, y no se toca la entrada del menú con 34 VPS en producción.

Conviene aclarar un diagnóstico equivocado que se manejó durante el análisis: se
creyó que `SIGWINCH` cortaba el `read` y hacía salir del menú. Se comprobó que no:
el trap corre y bash reanuda el `read` con normalidad. No había tal falla y no se
modificó nada de eso.

## Archivos

- `menu` / `Modulos/menu`: `ws_short_label` (nueva), `mant_interval_label`,
  `trafmonitor_summary`, `security_n3n3_summary`, `service_names_array`,
  `_l2_ancho_max` (nueva), `_l2_flush`, `line_two`, `line_two_secondary`, `line_top`.
- `tests/test_v702_security_engine.py`: la prueba fijaba el texto `SEG AUTO`;
  ahora espera `Seg Auto`. Mismo propósito, sólo el texto.
- Versión v7.35 en todos los puntos canónicos; lista de instalación embebida
  regenerada en `open.py`, `script/64/Plus` y `script/arm64/Plus`.

## Validación

- Banco de pruebas que dibuja el menú a 11 anchos (104 a 40): bordes alineados en
  todos, sin texto cortado, y el paso a una columna ocurre a la vez en los dos bloques.
- `ws_short_label` probado en 5 casos: sin procesos, una redirección, dos
  redirecciones, duplicados y línea sin puerto.
- Suite completa: **953 pasadas, 20 fallas** — las mismas 20, con los mismos
  nombres, que el repo intacto en v7.34. Cero regresiones.
- `bash -n` sobre los 28 archivos modificados.
- Copias raíz y `Modulos/` idénticas entre sí. Permisos sin cambios.

## Observación, sin tocar

`files/menu` está en **v7.05**. No figura en `Install/list`, no entra en el bundle
del Manager y nadie lo instala: es un resto de una estructura vieja. No se modificó.
