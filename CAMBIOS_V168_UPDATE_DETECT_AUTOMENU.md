# V-1.68 N3N3-1A-PR0-CODE

Cambios puntuales sobre V-1.67:

- El actualizador ahora detecta la versión remota mirando varios archivos de versión:
  - `Modulos/versao`
  - `Install/versao`
  - `Sistema/versao`
  - `VERSION`
- Elige la versión numéricamente más alta, evitando que el panel quede viendo una versión vieja si un archivo no fue actualizado en GitHub.
- `verifatt` y el encabezado del menú usan la misma lógica multi-fuente.
- El update preserva el llamador de AUTO MENU y no pisa `/etc/profile.d/n3n3_auto_menu.sh` si ya existe y está activo.
- Solo repara `/etc/profile` o `/root/.bashrc` si tienen error de sintaxis real.
- Se mantiene el instalador `N3N3-PRO` y compatibilidad con `ssh-plus`.
