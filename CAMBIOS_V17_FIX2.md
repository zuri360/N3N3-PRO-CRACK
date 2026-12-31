# N3N3-1A-PR0 - Fix V-1.7.1

Cambios:
- BadVPN corregido: systemd ahora usa puerto literal, sin expansion ${VAR:-PORT}.
- BadVPN mata procesos anteriores antes de cambiar de puerto y tiene fallback con nohup.
- Barras de RAM/CPU cambiadas a estilo tecno con ▰/▱ y color por consumo.
- Recuadro del menú ajustado a ancho menor para evitar corrimiento en Bitvise/xterm.
- Estados siguen el formato (◉) activo / (○) inactivo.
