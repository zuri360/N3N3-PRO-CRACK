# V-4.83 N3N3-1A-PR0-CODE

## Fix visual instalador / barra de progreso

- Se corrigió la pantalla de instalación para que no imprima un recuadro completo en cada avance.
- Ahora el instalador dibuja el marco principal una sola vez y actualiza solamente la barra y el mensaje.
- Se agregó limpieza ANSI compatible con Termius/SSH para evitar pantallas apiladas.
- Se reinicia el modo de pantalla fija cuando aparecen diálogos reales como base de usuarios o reseller.
- Se corrigió el progreso para no bajar de 18% a 15% luego de validar GitHub.

## Sin tocar funciones sensibles

- No se tocaron bots.
- No se tocó tráfico.
- No se tocaron usuarios por gigas.
- No se tocó HWID/TOKEN.
- No se tocó backup/restauración.
- No se tocó Manager.
- No se tocó CheckUser ni redirección de puertos.
