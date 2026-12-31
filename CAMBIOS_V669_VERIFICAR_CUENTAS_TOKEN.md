# N3N3-IA-PRO v6.69 — Verificacion de cuentas TOKEN + hash unificado

## Por que
Al probar en vivo aparecio un caso real: cuentas TOKEN creadas ANTES de
configurar la clave unica quedan con el token como contraseña. La app manda
token + clave unica, el servidor espera token + token, y da
"No se pudo autenticar con el servidor".

## Nueva opcion [06] VERIFICAR CUENTAS
Dentro de [03] TOKEN / HWID -> [08] CONFIGURACION TOKEN:

  [01] GENERAR CLAVE AUTOMATICA     [04] APLICAR A TOKEN EXISTENTES
  [02] ESCRIBIR / EDITAR CLAVE      [05] QUITAR CLAVE UNICA
  [03] VER CLAVE COMPLETA           [06] VERIFICAR CUENTAS
                                    [00] VOLVER

[06] compara la contraseña REAL de cada cuenta TOKEN (la de /etc/shadow)
contra la clave unica configurada, y lista una por una:

  [OK]   n3n34f2a1b762bd4409237fb      -> conecta bien
  [MAL]  n3n3MALA00112233445566        -> NO va a poder conectar
  [BLOQ] cuenta bloqueada / sin hash

Al final muestra el total y, si hay alguna mal, avisa que se arregla con [04].

Soporta hash MD5 ($1$) con openssl y cualquier otro formato via python3.

## Hash unificado en [04]
[04] APLICAR A TOKEN EXISTENTES usaba `chpasswd`, que en Ubuntu 22/24 escribe
el hash en formato yescrypt ($y$), distinto al MD5 ($1$) que usa el alta.
Ahora [04] usa `openssl passwd -1` + `usermod -p`, el MISMO metodo del alta,
y deja `chpasswd` solo como respaldo si eso falla. Asi una cuenta reparada
queda identica a una recien creada.

## Verificaciones
- Cuenta creada sin clave -> [06] la marca [MAL] -> [04] la repara ->
  [06] la marca [OK]. Verificado contra /etc/shadow con python crypt.
- Hash despues de [04]: $1$ (igual que el alta). Antes quedaba $y$.
- Escenario mixto de 7 cuentas: detecto exactamente la unica desincronizada.
- Menu y submenu correctos a 80 y a 50 columnas (zoom).
- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes.
- Sin archivos faltantes ni sobrantes. HWID sin tocar.

## Archivos modificados (10)
Modulos/usuarios_token_hwid  (verificador + hash unificado)
menu, Modulos/menu, attscript, Modulos/attscript,
VERSION, versao, Sistema/versao, Modulos/versao, Install/versao

Marcador de impacto: `N3N3_VERIFICAR_CUENTAS_TOKEN_V669`.
