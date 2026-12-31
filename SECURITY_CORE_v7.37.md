# N3N3-IA-PRO v7.37 · SECURITY CORE

Segunda etapa de la migración iniciada en v7.36. La actualización inicia en modo de migración; el modo estricto se activa explícitamente.

- Permiso v2 firmado Ed25519: KEY actual, versión, instalación, fingerprint,
  vencimiento máximo de 2 horas y nonce nuevo en cada solicitud.
- Rechazo de firmas falsas, respuestas reutilizadas, redirecciones HTTP,
  permisos vencidos, de otra KEY/VPS/versión y respuestas sobredimensionadas.
- Install ID concurrente estable y persistencia atómica de permisos.
- Renovación independiente cada 5 minutos, sin cambiar el cron de licencia.
- `n3n3-core enable-strict`: sólo activa después de sincronizar y verificar
  un permiso v2. El guard del menú lo exige; no detiene SSH, VPN ni servicios.
- `n3n3-core verify-release SECURITY_RELEASE.json DIRECTORIO` y
  `verify-file SECURITY_RELEASE.json RUTA_RELATIVA ARCHIVO`: validación de
  firma, archivos alterados, rutas y downgrade de versión.

## Límites y promoción

Clave pública de producción: `+v1cMD9wZXIMu435xVeBwzodp8LYs6i+4WAlpNlK8pk=`.
Identificador: `n3n3-production-2026-10`. La privada queda fuera de Git y de los ZIP.
La verificación de release es una herramienta explícita: aún NO cubre toda
la cadena de descargas del instalador heredado. No describir esta versión
como protección total ni como resistente al administrador root.

El Manager debe tener el PEM de producción externo antes de activar modo
estricto. Manager v3.93 incluye `provision_security_signer.py`: valida que el
PEM corresponde a esta pública, respalda la configuración y configura el
servicio; revierte si no recupera su health. No genera claves arbitrarias.

La validación LAB inicial cubrió actualización v7.36 → v7.37, reinicio,
permiso vigente, renovación, modo estricto y caída temporal del Manager.
La evidencia de la compilación final se entrega con los paquetes.

El modo de migración conserva la autoridad KEY-CODE existente. En estricto,
un corte de red permite usar un permiso todavía vigente; vencido, bloquea
el acceso al menú hasta renovar. La revocación offline está limitada por
la vigencia del permiso (hasta 2 horas). Rollback administrativo explícito:
retirar `/etc/n3n3/strict-mode` y restablecer la versión respaldada.
