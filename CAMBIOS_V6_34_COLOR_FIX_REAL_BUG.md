# v6.34 — Bug real de color encontrado y corregido (con prueba completa)

## El bug real (no era el color en sí)
Confirmado con conexión TLS real: el color NO rompía la conexión a nivel
protocolo — probé el formato exacto del `ubuntu22.sh` original (yellow/gray)
y mi propio formato, los dos conectan perfecto.

El bug real estaba en la EDICIÓN: al guardar un color, el reemplazo usaba
comillas DOBLES (`<font color="yellow">`) insertadas dentro de un string de
Python que YA está delimitado por comillas dobles (`RESPONSE = "..."`). Eso
corta el string de Python antes de tiempo y deja el archivo con error de
sintaxis — por eso el proxy no podía ni arrancar después de cambiar el color.

Reproducido en aislado: de 5 ediciones de color consecutivas, las 5 quedaban
con `SyntaxError`. Sin color, las 5 quedaban bien — coincide exacto con lo
que reportó el usuario.

## Fix
Cambié el atributo HTML a comillas simples: `<font color='yellow'>`. Sin
conflicto con las comillas dobles del string de Python. Reproducidas las
mismas 5 ediciones con el fix: las 5 quedan con sintaxis válida.

## Verificación completa hecha esta vez (no solo lectura de código)
1. Reproduje el bug real con la función bash extraída del módulo.
2. Confirmé el fix con la misma función, 5 ediciones consecutivas, sintaxis
   válida en las 5.
3. Prueba de punta a punta con `stunnel4` real instalado: archivo editado
   con color → certificado real → stunnel real escuchando → cliente TLS
   real conectando → respuesta descifrada exactamente igual a lo editado
   (`<font color='yellow'><strong>Internet Premium 2026</strong></font>`).
4. Agregué una red de seguridad extra en `edit_pdirect_banner` y
   `sslpy_banner_menu`: después de escribir, valida con `python3 -m
   py_compile` — si por algún motivo quedara mal, restaura automáticamente
   el backup en vez de dejar el script roto.

Color reactivado en MINI BANNER PYDIRECT y en SSL+PY, con este fix.

## Pendiente
No se pudo probar contra una VPS real ni contra la app "HTTP Custom"
específica del usuario. Recomendado confirmar ahí antes de cerrar del todo.
