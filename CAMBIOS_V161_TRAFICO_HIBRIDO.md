# V-1.61 N3N3-1A-PR0-CODE

Corrección puntual del módulo [12] TRÁFICO POR USUARIO.

- Se mantiene el resto del script sin cambios funcionales.
- Nuevo método híbrido:
  - TCP por sesión real usando `ss` para SSH/Dropbear y conexiones internas PY/PDirect -> SSH.
  - UDP BadVPN por IP remota cuando coincide con usuarios activos.
  - Fallback TCP por IP cuando el kernel no expone bytes por sesión en `ss`.
- No reparte tráfico en partes iguales.
- Lo que no puede atribuirse queda como SISTEMA para cerrar con RED GLOBAL.
- Agrega diagnóstico mejorado: puertos SSH/Dropbear, Python/PDirect, BadVPN, pares usuario/IP y conexiones atribuibles.
