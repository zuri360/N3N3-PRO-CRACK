# V-1.67 N3N3-1A-PR0-CODE

## Fix definitivo: MONITOR TRÁFICO POR USUARIO

Solo se modificó Modulos/trafico_usuarios. Nada más.

### Causa raíz (3 bugs juntos que se cancelaban)

**Bug 1 — PROCSTATE clave rota (causa principal):**
El archivo de estado entre escaneos guarda 5 campos separados por |:
  user|pid|starttime|rchar|wchar
Pero al releer usaba `read -r key r w` (3 variables), que asigna:
  key=user  (solo el primer campo, no user|pid|starttime)
  r=pid     (incorrecto)
  w=starttime|rchar|wchar (el resto)
Al buscar old_r["user|pid|starttime"], nunca encontraba el valor guardado como
"user". Resultado: oldr siempre vacío → sin delta → 0 para todos.

**Bug 2 — online_session_pids emitía 4 campos:**
Los procesos se emitían como "user|pid|starttime|TIPO" (4 campos).
scan_proc_io leía 3: u=user, pid=pid, st="starttime|TIPO".
La clave quedaba "user|pid|starttime|TIPO" y el PROCSTATE guardaba 6 campos,
haciendo que la lectura de retorno fallara también.

**Bug 3 — Escalado que multiplicaba por cero (heredado de V165):**
Si net_down era 0 (primer scan o SCANSTATE recién limpiado), scale_down=0
y todos los deltas se multiplicaban por 0. Ahora scale mínimo es 1 (nunca cero).

### Fixes aplicados

1. read de PROCSTATE ahora usa 5 variables: `read -r _uk _pk _sk r w`
   y reconstruye key="$_uk|$_pk|$_sk". Lookup correcto → delta correcto.
2. online_session_pids ya no emite el sufijo |TIPO — emite 3 campos exactos.
3. Escala SEGURA: `(( sd < 1 )) && sd=1` garantiza nunca multiplicar por 0.

### Otras mejoras incluidas

- Tabla del reporte alineada: columnas 16+14+14+13 = 57 + 5 separadores = 62.
- [2] Escanear ahora hace doble muestra (baseline + 3s + medición) para que
  el primer escaneo manual ya muestre datos reales sin esperar el cron.
- Menú compacto con line_two para look más pro.
- Probado con proceso real de IO: 155 MB atribuidos correctamente en scan #2.
