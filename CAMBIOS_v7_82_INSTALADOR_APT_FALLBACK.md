# Core v7.82 - El instalador no se corta si falla un repositorio de apt

## Que pasaba
El arranque del instalador necesita `python3-cryptography` para verificar la firma Ed25519 del paquete
antes de bajar NeneCore. En Debian 11 el repositorio de seguridad puede responder 404 para ese paquete.
El arranque corre con `set -e`, asi que el error de apt lo cortaba ahi mismo y la VPS quedaba con el menu
y los modulos viejos, aunque el actualizador anterior ya mostraba la version nueva.

## Que cambia
- `apt-get update` y la instalacion de `python3-cryptography` ya no cortan el arranque si fallan.
- Si la version candidata no se puede bajar, se prueban una por una las versiones que ofrecen los
  repositorios configurados (incluida la del repositorio base de la distribucion).
- La firma se sigue verificando igual: sin verificador Ed25519 no se ejecuta el Core descargado.

## Alcance
- Cambian los cuatro arranques: `N3N3-PRO`, `install`, `ssh-plus` y `script/install`.
- No cambian modulos, motor, claves ni servicios.
