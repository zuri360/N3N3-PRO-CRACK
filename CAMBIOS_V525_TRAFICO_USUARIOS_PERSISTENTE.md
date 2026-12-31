# V5.42 - TRAFICO USUARIOS PERSISTENTE

- Se ocultó la línea visual de SISTEMA en TRAFICO REAL POR USUARIO.
- Se conserva internamente el cálculo de SISTEMA para no romper Mini Banner Custom Pro ni panel web.
- El reporte y CSV quedan enfocados en usuarios.
- El escaneo automático ahora instala timer systemd persistente además del cron.
- Si el escaneo estaba activo, se repara al entrar al monitor o al escanear.
- Se evita poner en cero `trafico_usuarios.db` por cambio/ausencia de modo al actualizar.
- El consumo solo se reinicia con la opción [5] Reiniciar contadores.
- CONTADOR TRAFICO se movió dentro de [14] VER TRAFICO POR USUARIO como opción [9].
- En Optimizar VPS la antigua opción [03] redirige a [14] y ya no figura como contador separado.
