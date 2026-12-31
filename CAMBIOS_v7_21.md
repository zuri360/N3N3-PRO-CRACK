# N3N3-IA-PRO v7.21 · Manager v3.70

Base: N3N3 v7.20 y Manager v3.69. Backend conserva v5.55.

## Optimización al Máximo

La opción **Modo VPS Liviana** ahora se llama **Optimización al Máximo**.
Ruta: **[21] Optimizar VPS PRO → [22] Optimización al Máximo**.

Menú, estado, resultados y errores usan cabecera azul, bordes cyan, letras en
negrita y colores de N3N3. Se adaptan a terminales angostas. La salida redirigida
se conserva sin colores ni borrado de pantalla.

El cambio es visual: se conservan el motor, el swap y los respaldos de v7.20.
Un perfil ya activo sigue activo y puede restaurarse con la misma opción. No se
activa ni desactiva por cambiar su nombre.

## CheckUser y cuentas

Los CheckUser propios **PanelWEB2, SSL, 2052 principal y 2052 compatible** usan
una lectura compartida y actualizada de la cuenta del sistema y de usuarios.db:

- Fecha y días comerciales iguales al criterio de la lista general, descontando
  el día técnico que agrega la creación de cuentas N3N3.
- Último límite guardado para la cuenta, sin recuperar un registro duplicado viejo.
- Identificación exacta por usuario SSH o código TOKEN/HWID; alias y deviceId no
  se usan para buscar otra cuenta.
- Una lectura fallida no se convierte en miles de días o un permiso inventado.
- Renovaciones y cambios de límite se reflejan en la siguiente consulta.
- La respuesta conserva los campos de la API que leen las apps.
- La cuenta sin vencimiento, comprobada en el sistema, conserva la representación
  numérica de compatibilidad y añade expiration_unlimited=true.

El código del servicio instalado también se actualiza: guarda copia previa,
valida el reemplazo y reinicia únicamente el CheckUser propio que estaba activo
si necesita cargar el código nuevo. Conserva puertos, configuración y bases.
Los servicios ausentes o detenidos no se activan. Si una instalación está
personalizada o no se puede verificar, queda PENDIENTE con detalle en el informe.

Comprobación local de runtimes propios, sin cambios:

```bash
python3 /bin/n3n3_checkuser_refresh --check
```

El conteo corresponde a sesiones identificables en el servidor, no al historial
de dispositivos que consultaron CheckUser. Una app que almacene la respuesta
hasta reconectar debe volver a consultarla para mostrar un cambio.
Los binarios externos de CheckUser App/4G no forman parte de esta corrección.

## IA apagada al iniciar

En instalación nueva la IA y la activación al abrir el panel empiezan apagadas.
Al actualizar una configuración anterior, se hace una migración única: se
respalda ia.conf y se deja la IA apagada conservando API, modelo y otros ajustes.

Para habilitarla: **Configuración IA → [01] Activar / Apagar IA**.
La activación manual posterior queda guardada y se respeta al reiniciar o
actualizar. Cambiar la API o el modo no la enciende. Restablecer la configuración
la deja apagada. Consultar estado o el informe de impacto no activa ni migra.

Respaldo de configuración anterior: `/etc/N3N3/ia.conf.pre-v721.*`.

## Actualizar

1. Publicar los paquetes completos en los repositorios habituales.
2. Actualizar el Manager y después N3N3 en las VPS.
3. Reabrir el menú para cargar los nuevos rótulos.
4. Consultar el resultado en **[22] → [04] → [03] Último resultado**.
5. Desde la app, comprobar una cuenta SSH, TOKEN o HWID conocida y comparar sus
   días y límite con el script. No hace falta recrear cuentas.

## Alcance de validación

Pruebas automatizadas en entornos aislados: datos de cuentas simulados, procesos
y servicios simulados, renovación, límites, UI, migración IA y actualización con
recuperación. Los ZIP completos incluyen las pruebas y el informe de validación.
No se aplicó esta versión a una VPS real ni se comprobó una APK conectada en
esta entrega.

Referencia del formato de vencimiento del sistema:
https://man7.org/linux/man-pages/man5/shadow.5.html
