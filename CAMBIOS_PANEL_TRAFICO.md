# Cambios panel y tráfico - N3N3-1A-PR0

- Movido ONLINE/VENCIDOS/TOTAL USUARIOS debajo de PUERTOS ACTIVOS y ESTADOS.
- VER y UPD quedan alineados a izquierda/derecha dentro del recuadro.
- IP queda alineada contra el lado derecho de la línea SISTEMA/IP.
- Separación de puertos activos con `|` y detección de redireccionamientos Python tipo `PY:80->22`.
- Agregado módulo `trafico_contador` para configurar cada cuántos días reinicia el contador de tráfico, reiniciarlo manualmente o desactivarlo.
- Agregada opción `[18] CONTADOR TRAFICO` en el menú principal.
