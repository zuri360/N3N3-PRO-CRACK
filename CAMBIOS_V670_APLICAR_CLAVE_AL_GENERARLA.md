# N3N3-IA-PRO v6.70 — Aplicar la clave en el momento de generarla

## Aclaracion importante
Un usuario TOKEN **nuevo** SIEMPRE toma la clave unica solo, al crearse.
NO hay que ir a [04] cada vez que se da de alta un cliente.
[04] es solo para cuentas que YA existian cuando se puso o se cambio la clave.

## Que cambia
Al generar [01] o editar [02] la clave unica, si hay cuentas TOKEN ya creadas
el script avisa y ofrece actualizarlas en el momento:

  Hay 8 cuenta(s) TOKEN ya creadas con la clave anterior.
  Las cuentas nuevas toman la clave solas; estas hay que actualizarlas.
  Aplicar la clave nueva ahora? (s/n):

  - s -> las actualiza y muestra el total.
  - n -> avisa que se puede hacer despues con [04] y no toca nada.

Si no hay ninguna cuenta TOKEN creada, no pregunta nada.

Asi ya no queda el paso suelto: al rotar la clave, en la misma pantalla
quedan todas las cuentas sincronizadas.

## Limpieza interna
La logica de aplicar la clave se unifico en `token_key_apply_all`, usada por
[01], [02] y [04]. Antes estaba duplicada dentro de [04].

## Verificaciones
- Usuario nuevo con la clave ya configurada: toma la clave unica sin tocar
  [04]. Verificado contra /etc/shadow.
- [02] cambiando la clave + responder "s": 8 de 8 cuentas actualizadas y
  [06] VERIFICAR CUENTAS marca todas OK.
- Responder "n": no toca ninguna cuenta ([06] las marca todas MAL) y despues
  [04] las repara igual que antes.
- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes.
- Sin archivos faltantes ni sobrantes. HWID sin tocar.

## Archivos modificados (10)
Modulos/usuarios_token_hwid
menu, Modulos/menu, attscript, Modulos/attscript,
VERSION, versao, Sistema/versao, Modulos/versao, Install/versao

Marcador de impacto: `N3N3_APLICAR_CLAVE_AL_GENERARLA_V670`.
