# N3N3 v7.34 · CheckUser: falsa alarma "El servicio no quedo escuchando correctamente"

Base exacta: N3N3 v7.33 / Manager v3.89. Entrega: N3N3 v7.34.

## El problema

En una VPS de 34, al instalar o reiniciar CheckUser PanelWEB2 el menú avisaba
**"El servicio no quedo escuchando correctamente"**, pero el servicio estaba
perfecto. Comprobado en la VPS afectada:

```
ss -tlnp   →  LISTEN 0 5 0.0.0.0:2052  users:(("python3",pid=53769,fd=3))
curl http://127.0.0.1:2052/count
           →  {"status":"online","data_version":"N3N3_CHECKUSER_DATA_V722",
               "service":"n3n3-checkuser-panelweb2","port":2052}
```

No era un servicio caído: era el menú preguntando demasiado pronto.

## Causa

Dos cosas distintas, las dos reales.

**1. El menú esperaba 2 segundos fijos.** Después de `systemctl restart` hacía
`sleep 2` y preguntaba una sola vez. En una VPS cargada, Python puede tardar
más que eso en tomar el puerto. Si tardaba 3 segundos, el menú ya había dado
el veredicto: falsa alarma, aunque el servicio levantara bien un segundo
después. Por eso pasaba en una sola VPS y no en las otras 33 — es la más
cargada, no la que está rota.

**2. `StartLimitIntervalSec=0` estaba en la sección equivocada.** Iba dentro de
`[Service]`, y systemd esa directiva sólo la lee en `[Unit]`: en `[Service]` la
ignora en silencio. El resultado es que el límite de reintentos seguía activo,
así que un servicio que se reiniciara varias veces seguidas podía quedar
bloqueado por systemd con `start request repeated too quickly`. Silencioso,
porque systemd no avisa del error de ubicación.

## Cambios

- `Modulos/checkuser_panelweb2` (V-6.52 → **V-6.53**)
  - `StartLimitIntervalSec=0` movido de `[Service]` a `[Unit]`.
  - Nueva función `wait_ready`: en lugar de `sleep 2` y una sola pregunta,
    reintenta hasta 20 segundos y da el veredicto recién cuando el servicio
    está activo, el puerto escuchando y `/count` responde. Si de verdad está
    caído, falla igual — no se cuelga.
  - Mientras espera muestra "Levantando el servicio, aguardá unos segundos...".
- `Modulos/checkuser_app`
  - Mismo arreglo de `StartLimitIntervalSec=0`: de `[Service]` a `[Unit]`.
- Versión v7.34 en todos los puntos canónicos; lista de instalación embebida
  regenerada en `open.py`, `script/64/Plus` y `script/arm64/Plus`.

La marca que exige el instalador (`N3N3_CHECKUSER_DATA_V721`) queda intacta.

## Lo que NO se tocó, a propósito

El mismo patrón "reiniciar + esperar poco + preguntar una vez" aparece en otros
**23 lugares** (`initbot`, `menu`, `botteste`, `n3n3_telegram_ssh_bot`,
`Modulos/bot_admin_vps`, `Modulos/sslpy`, `Modulos/badvpn`,
`IA_N3N3/claro/n3n3_claro_menu`, entre otros). Ninguno dio problemas y ninguno
se modificó: con 34 VPS en producción no se toca lo que no falló. Queda anotado
por si algún día aparece el mismo síntoma en otro módulo.

Barrido de todo el repo después del arreglo: no queda ningún
`StartLimitIntervalSec` mal ubicado.

## Validación

- `bash -n` sobre los dos módulos y sobre los 27 archivos modificados: sin errores.
- Suite completa: **953 pasadas, 20 fallas** — exactamente las mismas 20 fallas,
  con los mismos nombres, que el repo intacto en v7.33 (dependen de systemd y red,
  no del cambio). Cero regresiones.
- Prueba del arreglo con una VPS lenta simulada:
  - puerto que aparece recién a los 6 s → detectado (antes: falsa alarma a los 2 s).
  - servicio realmente caído → falla correctamente a los 20 s, no se cuelga.
- Copias raíz y `Modulos/` siguen idénticas entre sí (`menu`, `attscript`,
  `puente`, `n3n3_update_impact_check`, `versao`).
- Permisos de archivo sin cambios.

## Pendiente del lado del Manager

El bundle del Manager (`n3n3_bundle.zip`) sirve los módulos **antes** que GitHub
(`/dl usa bundle local primero, GitHub solo respaldo`). Ese bundle todavía trae
la v7.33, así que las VPS que actualizan contra el Manager van a seguir
recibiendo el módulo viejo hasta que el bundle se regenere con estos 10 archivos:

`attscript`, `checkuser_app`, `checkuser_panelweb2`, `conexion_manager`, `menu`,
`n3n3_license_client`, `n3n3_update_impact_check`, `n3n3_vps_lite`, `puente`, `versao`.
