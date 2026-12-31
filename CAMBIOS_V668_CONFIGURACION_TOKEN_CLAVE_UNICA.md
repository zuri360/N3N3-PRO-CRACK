# N3N3-IA-PRO v6.68 — Configuracion de TOKEN con clave unica de app

## Idea
El TOKEN que genera la app en cada telefono es el USUARIO.
La CLAVE UNICA que se configura en el script es la CONTRASEÑA, la misma
para todos los token, y va cargada dentro de la app.
Resultado: al cliente se le pide SOLO el token. Nada de usuario ni clave.

## Nueva opcion [08] CONFIGURACION TOKEN
Dentro de [03] TOKEN / HWID:

  [01] GENERAR CLAVE AUTOMATICA     [04] APLICAR A TOKEN EXISTENTES
  [02] ESCRIBIR / EDITAR CLAVE      [05] QUITAR CLAVE UNICA
  [03] VER CLAVE COMPLETA           [00] VOLVER

- [01] genera una clave aleatoria de 24 caracteres (openssl).
- [02] permite escribir la clave a mano. Valida 6 a 64 caracteres:
  letras, numeros y . _ - @ #  (sin espacios ni ":", que romperian
  chpasswd y /etc/passwd).
- [03] muestra la clave completa para copiarla a la app.
- [04] reescribe la contraseña de TODAS las cuentas TOKEN ya creadas con
  la clave actual (util al rotar la clave). Pide confirmacion.
  NO toca cuentas HWID ni SSH normales.
- [05] vuelve al comportamiento anterior (token = usuario y contraseña).

La clave se guarda en `/etc/N3N3/token.conf` con permisos 600, junto con
la fecha de ultima actualizacion.

## Alta de cuentas TOKEN
El flujo es el mismo de siempre: alias/cliente -> token -> dias -> limite.
Cambios:
- Si hay clave unica configurada, la contraseña de la cuenta pasa a ser la
  clave unica (antes era el propio token).
- La pantalla de alta avisa de que modo esta usando y muestra la clave
  enmascarada.
- El resumen final muestra la contraseña real que quedo.
- El menu principal del modulo muestra arriba el estado:
  "Clave unica app: CONFIGURADA (abc***xyz)" o "SIN CONFIGURAR -> opcion [08]".

## Compatibilidad
- SIN clave unica configurada, todo funciona exactamente como antes
  (token = usuario y contraseña). Las VPS que no configuren nada no notan
  ningun cambio.
- HWID clasico y HWID HTTP Custom 64+ NO fueron modificados: siguen usando
  el propio HWID como contraseña.
- Las bases (User-TOKEN, User-HWID, usuarios.db, senha/) mantienen el mismo
  formato, asi que backup, restauracion, clonacion y limites siguen igual.
  En `senha/` se guarda la contraseña real de la cuenta.

## Verificaciones hechas en banco de pruebas
- Cuenta TOKEN creada con clave unica: verificado contra /etc/shadow que
  abre con la CLAVE UNICA y NO con el token. Registrada en User-TOKEN,
  usuarios.db y senha/.
- Rotacion de clave + [04]: la cuenta pasa a abrir con la clave nueva y
  deja de abrir con la vieja. senha/ actualizado.
- Cuenta HWID creada en paralelo: abre con su propio HWID, no con la clave
  unica, y queda intacta despues de aplicar [04].
- Sin clave configurada: la cuenta TOKEN abre con el propio token (igual
  que antes de esta version).
- Claves invalidas (cortas o con ":") rechazadas sin crear el archivo.
- Menu y submenu correctos a 80 y a 50 columnas (zoom).
- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes. Sin archivos
  faltantes ni sobrantes.

## Archivos modificados (10)
Modulos/usuarios_token_hwid  (toda la funcionalidad nueva)
menu, Modulos/menu, attscript, Modulos/attscript,
VERSION, versao, Sistema/versao, Modulos/versao, Install/versao  (version)

## Pendiente para la app (layout)
La app tiene que generar un token unico por telefono y llevar cargada esta
misma clave unica como contraseña fija.

Marcador de impacto: `N3N3_TOKEN_CLAVE_UNICA_APP_V668`.
