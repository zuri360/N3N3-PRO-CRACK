# N3N3-IA-PRO v6.72 — Conteo de conexiones (00/10 arreglado)

## El problema
En el panel de la app las conexiones salian siempre 00 aunque el cliente
estuviera conectado.

## La causa
Las tres funciones `online_count` de los checkuser contaban asi:

    ps -eo user=,comm=      ->  compara fields[0] con el nombre del usuario

`ps` TRUNCA el nombre de usuario a 8 caracteres y le pone un "+":

    n3n34f2+ sshd-session

Con usuarios cortos (user/clave) coincidia, pero un token de 24 caracteres
como `n3n34f2a1b762bd4409237fb` NUNCA coincide -> el contador daba 0 siempre.

Ademas, OpenSSH 9.8+ nombra el proceso de sesion `sshd-session` en vez de
`sshd`, asi que en VPS nuevas tampoco contaba ni con usuarios cortos.

## La solucion
`online_count` ahora resuelve el UID numerico del usuario con `pwd.getpwnam`
y compara contra `ps -eo uid=,comm=`. El UID no se trunca nunca.
La lista de procesos reconocidos suma `sshd-session`:

    ("sshd", "sshd-session", "dropbear", "openvpn", "ssh")

Aplicado en los tres modulos que tenian el patron viejo:
  Modulos/menu_checkuser
  Modulos/checkuser_panelweb2
  Modulos/checkuser_ssl_panel

`Modulos/checkuser2052` y `Modulos/checkuser_go` usan `pgrep -u`, que resuelve
bien los nombres largos: no tenian el bug y no se tocaron.

## Verificacion
Con dos procesos reales (`sshd-session` y `sshd`) del usuario token
`n3n34f2a1b762bd4409237fb`:

    ps muestra          : n3n34f2+ sshd-session
    CONTEO VIEJO        : 0    <- el bug
    CONTEO NUEVO        : 2    <- correcto

Un cliente conectado genera un proceso propio, asi que ahora el panel muestra
01/10, y sube segun cuantos esten usando el mismo token.

- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes.
- Sin archivos faltantes ni sobrantes. Nada mas fue modificado.

## Archivos modificados (12)
Modulos/menu_checkuser, Modulos/checkuser_panelweb2, Modulos/checkuser_ssl_panel
menu, Modulos/menu, attscript, Modulos/attscript,
VERSION, versao, Sistema/versao, Modulos/versao, Install/versao

IMPORTANTE: despues de actualizar hay que REINICIAR el servicio de checkuser
para que tome el codigo nuevo ([19] MODO CONEXION -> [15] MENU CHECKUSER,
apagar y volver a encender).

Marcador de impacto: `N3N3_CONTEO_CONEXIONES_UID_V672`.
