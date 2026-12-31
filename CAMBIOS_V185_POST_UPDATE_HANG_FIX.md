# V-1.85 N3N3-1A-PR0-CODE

## Fix: Menú se cuelga al re-ingresar luego de actualizar con [16]

### Causa raíz (3 factores combinados)

1. **Watchdog de 8 segundos mata el curl de licencia**
   El menú lanza un watchdog que mata wget/curl si `__N3N3_READY` no existe en 8 segundos.
   La guarda de licencia (`n3n3_license_guard_menu`) corre ANTES de que se cree ese archivo,
   y sus llamadas curl pueden tardar hasta 12 segundos → el watchdog las mata.

2. **n3n3_check_remote devuelve rc=11 (sin respuesta)**
   Con el curl matado, el manager no responde → rc=11.
   Si `n3n3_last_ok_valid` era falso, el código llamaba a `n3n3_wait`
   que hace `read -r _` sin timeout → **cuelgue infinito**.

3. **attscript no refrescaba N3N3_LAST_OK**
   El instalador activa la licencia y setea N3N3_LAST_OK=ahora.
   La actualización con [16] no actualizaba ese timestamp, entonces
   `n3n3_last_ok_valid` podía quedar falso si el cache era viejo.

### Fixes aplicados

**`Modulos/n3n3_license_client`**
- rc=11 (manager sin respuesta): ya no bloquea con `read`. Muestra aviso 2 segundos y continúa (return 0).
- rc=* (otro error): igual, continúa en lugar de colgar.

**`Modulos/menu`**
- Se hace `touch "$__N3N3_READY"` ANTES de la guarda de licencia para que el watchdog
  no mate los curl de validación.
- Se hace `rm -f "$__N3N3_READY"` DESPUÉS para que `main_menu` lo re-cree normalmente.

**`Modulos/attscript`**
- Después de aplicar la actualización, refresca `N3N3_LAST_OK` en `/etc/N3N3/license.conf`
  (solo si ya existe un CODE configurado). Esto garantiza que la próxima apertura del menú
  tome el camino rápido sin llamadas de red.

### Resultado
- Actualizar con [16] → salir → volver a entrar: menú abre normalmente.
- Compatible con instalación con y sin licencia configurada.
