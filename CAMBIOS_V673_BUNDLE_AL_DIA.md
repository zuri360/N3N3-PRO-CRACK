# N3N3-IA-PRO v6.73 / Manager v3.07 — Bundle al día

## Por que sube de version
Un cliente nuevo instalo y le quedo la v6.63 en vez de la ultima.

Causa: una instalacion nueva NO baja nada de GitHub. Baja todo desde
`TU-MANAGER/dl/...`, y el Manager lo sirve desde su `n3n3_bundle.zip` LOCAL
(en app.py: "Manager/local PRIMERO. GitHub queda solo como respaldo").
O sea que la version que recibe un cliente nuevo la decide el Manager de la
VPS, no el repositorio.

El Manager instalado seguia siendo el de bundle v6.63
(APP_COMMIT = manager-sync-n3n3-v663-badvpn-autostart-7300), porque los
parches anteriores del Manager no incluian manager.py: al no cambiar la
version, el updater informaba "v3.00 -> v3.00" y no aplicaba el paquete,
asi que el bundle local quedaba viejo.

## Que trae esta version
- Script v6.73 y Manager v3.07 con APP_VERSION y APP_COMMIT actualizados,
  para que el updater detecte el cambio y aplique de verdad.
- Las 3 copias del bundle del Manager regeneradas en v6.73:
  `n3n3_bundle.zip`, `server/n3n3_bundle.zip` y la carpeta `bundle/`.
- `backend_bundle.zip` SIN MODIFICAR.

## Como verificar en la VPS despues de actualizar
    grep -E "^APP_(VERSION|COMMIT)" /opt/n3n3-manager/manager.py
    curl -s http://127.0.0.1:8088/dl/VERSION

La segunda linea muestra que version esta entregando a los clientes NUEVOS.
Tiene que decir v6.73. Recien ahi una instalacion nueva sale directo en la
ultima version, sin tener que actualizar despues.

## Verificaciones
- 233 scripts bash: sintaxis OK. `_mdls`: 0 faltantes.
- menu == Modulos/menu. validate_release.py: TODO OK.
- Sin archivos faltantes ni sobrantes.

Marcador de impacto: `N3N3_BUNDLE_AL_DIA_V673`.
