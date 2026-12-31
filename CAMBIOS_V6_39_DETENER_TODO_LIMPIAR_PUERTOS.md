# v6.39 — Nueva opción [09] DETENER TODO / LIMPIAR PUERTOS

## Problema
Al desactivar SSL+PY ([05]), solo se borraba SU sección (`[sslpy]`) de
stunnel.conf. Si quedaba una sección vieja de [06] SSL TUNNEL (de pruebas
anteriores, aunque no se usara activamente), el puerto seguía "ocupado"
para stunnel y [01] CONFIG RAPIDA volvía a chocar al querer usar 443.

## Fix: nueva opción [09]
Detiene SSL+PY, detiene stunnel4 por completo, y BORRA TODAS las
secciones de `stunnel.conf` (no solo la de SSL+PY) — dejando solo el
encabezado base. Muestra antes cuáles secciones se van a borrar y pide
confirmación explícita (avisando que si había algo de [06] también se
borra). Después de esto, cualquier puerto queda libre para reconfigurar
desde cero con [01] o [02].

## Verificación
Probado con stunnel.conf conteniendo dos secciones ([sshssl] y [sslpy]):
- Cancelar (responder "N"): confirmado que no toca nada, archivo intacto.
- Confirmar (responder "s"): confirmado que el archivo queda reducido
  solo al encabezado, y que el `active.conf` de SSL+PY se borra.
