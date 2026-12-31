# V-1.86 N3N3-1A-PR0-CODE

## Fix: Tráfico DOWN/UP invertido en el monitor por usuario

### Causa raíz

**Bug 1 — DOWN y UP al revés en scan_proc_io**
El método proc+iptables tenía la interpretación invertida:
- `ipt OUTPUT uid-owner` captura bytes que el proceso sshd-session ENVIÓ hacia internet
  (requests del cliente reenviados) = UPLOAD real del usuario
- `rchar - ipt` = bytes que el proceso LEYÓ de internet (contenido descargado) = DOWNLOAD real

El código los tenía asignados al revés: `down=ipt_delta` y `up=rchar-ipt`.
Resultado: usuarios con 400 MB DOWN y 5.5 GB UP cuando en realidad es lo opuesto.

**Bug 2 — scan_proc_io corría siempre (doble conteo)**
scan_ss_tcp (método ss) ya medía el tráfico correctamente con bytes_sent/bytes_received,
pero scan_proc_io también corría siempre y sumaba sus valores encima → doble conteo.

### Fixes aplicados (`Modulos/trafico_usuarios`)

**Fix 1:** Swap en la asignación DOWN/UP del branch iptables de scan_proc_io:
  ```
  Antes: down=ipt_delta, up=rchar-ipt
  Ahora: up=ipt_delta,   down=rchar-ipt
  ```

**Fix 2:** scan_proc_io ahora es fallback de ss (igual que scan_tcp_ip_fallback).
  Cascada de métodos: ss → proc+ipt → tcp_ip_fallback

### Acción recomendada
Después de actualizar, usar opción [5] REINICIAR CONTADORES para limpiar
los datos acumulados con la dirección incorrecta y comenzar desde cero.
