# V-1.59 N3N3-1A-PR0-CODE - Fix AUTO MENU

- Corrige AUTO MENU para abrir al iniciar sesión SSH.
- Usa /etc/profile.d/n3n3_auto_menu.sh y respaldo en /root/.bashrc.
- Evita bucles con locks por TTY y variable N3N3_AUTO_MENU_SAFE_RUNNING.
- Limpia hooks viejos menu; que podían no abrir o colgar la sesión.
