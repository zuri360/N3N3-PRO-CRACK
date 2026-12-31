# N3N3-IA-PRO v6.65 — Mantenimiento con refresco de CPU + Modo Conexión sin redundancia

## Mantenimiento programado (Modulos/mantenimiento)
- Nueva funcion `refresh_cpu`: ademas de RAM y servicios/puertos, ahora refresca
  procesos del procesador. Solo acciones seguras:
  - Zombies: avisa al proceso padre (kill -CHLD) para que los recoja. No mata nada.
  - Diagnosticos huerfanos: cierra speedtest/nload SOLO si llevan mas de 10
    minutos SIN terminal (colgados). Nunca toca sshd, dropbear, squid, stunnel,
    badvpn, openvpn ni sesiones de clientes.
  - Compacta memoria (compact_memory) para aliviar fragmentacion y scheduler.
  - Muestra TOP 5 procesos por CPU al terminar.
- `[01] Refrescar RAM` pasa a `[01] Refrescar RAM + CPU` (ejecuta ambos).
- El mantenimiento PROGRAMADO por cron (`--run`) ahora incluye el refresco de
  CPU en cada ciclo, junto con RAM y reload de servicios.

## Modo Conexión [19] — revisión completa + limpieza
- Verificado que las 19 opciones tienen destino real: 13 funciones internas
  del menu + 5 modulos (redireccion_python, sslpy, badvpn, menu_checkuser,
  udp_agn), todos presentes y con sintaxis OK.
- ELIMINADA la redundancia: [05] PROXY SOCKS/PYTHON abria el mismo modulo que
  [13] WEBSOCKET (redireccion_python). Se quito la entrada duplicada.
- Renumeracion SIN tocar los numeros mas usados: [13] WEBSOCKET/PYTHON,
  [14] BADVPN y [15] MENU CHECKUSER quedan EXACTAMENTE donde estaban.
  Nuevo orden: 01-04 igual, 05 SSL TUNNEL, 06 SSLH, 07 CHISEL, 08 SLOWDNS,
  09 V2RAY/XRAY, 10 TROJAN-GO, 11 SSL+PY, 12 SEGURIDAD, 13-18 igual que antes.
  La tecla 19 sigue abriendo SEGURIDAD como alias legacy.
- Fix visual en BADVPN: cuando el servicio no existe, el estado
  "inactive/not-found" metia un salto de linea que rompia el recuadro.
  Saneado a una sola linea. DEFAULT_PORT 7300 y autostart intactos.
- Fix `line_title` en n3n3_ui: "By El-NeNe-Pro" ahora con margen en TODOS los
  modulos (antes solo estaba corregido en el menu principal).

## Verificaciones
- Integridad auditada archivo por archivo contra el ZIP validado v6.64 antes
  de empezar (se restauro el arbol al estado conocido).
- refresh_cpu probado en vivo: 0 procesos activos afectados.
- Modulos 13/14/15 abiertos desde el menu real en sandbox.
- Lista de archivos final == original v6.63 (+ changelogs V664/V665).
- Sweep bash, _mdls, paridades, render 80/58 col: ver resumen de release.

Marcador de impacto: `N3N3_MANTENIMIENTO_CPU_MC19_LIMPIO_V665`.
