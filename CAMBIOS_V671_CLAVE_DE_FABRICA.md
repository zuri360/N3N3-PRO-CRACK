# N3N3-IA-PRO v6.71 — Historial de clave única

## Que cambia
Esta versión histórica incorporó una clave inicial distribuida. Por seguridad,
su valor fue retirado del código y de la documentación en v7.01.

En v7.01 una VPS nueva debe generar o escribir su propia clave. Durante una
actualización, Install/list migra la clave legacy local a
`/etc/N3N3/token.conf` antes de reemplazar el módulo.

Estados actuales:
  ACTIVA (clave propia) -> configurada o migrada localmente
  SIN CONFIGURAR        -> instalación nueva, usar [01] o [02]
  DESACTIVADA a mano    -> se apagó con [05], vuelve token = contraseña

[05] QUITAR CLAVE desactiva la clave propia. Se puede reactivar con [01] o [02].

## Verificaciones
- VPS limpia sin token.conf: el menú muestra "SIN CONFIGURAR" y no existe una
  credencial de fábrica distribuida.
- Cambiar a clave propia con [02]: pasa a "ACTIVA (clave propia)" y actualiza
  las cuentas existentes.
- [05] desactivar: una cuenta nueva vuelve a abrir con el propio token.
- Reactivar con [01]: vuelve a "ACTIVA".
- [06] VERIFICAR CUENTAS: 9 de 9 OK.
- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes. HWID sin tocar.

## Archivos modificados (10)
Modulos/usuarios_token_hwid
menu, Modulos/menu, attscript, Modulos/attscript,
VERSION, versao, Sistema/versao, Modulos/versao, Install/versao

Marcador de impacto: `N3N3_CLAVE_DE_FABRICA_V671`.
