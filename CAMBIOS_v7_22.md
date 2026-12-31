# N3N3 v7.22 · Conexiones claras y limitador de excedentes

Paquetes completos sobre N3N3 v7.21 y Manager v3.70. Esta entrega corresponde a **N3N3 v7.22 + Manager v3.71**; Backend conserva v5.55.

## Cómo se ve

En el menú principal:

- **[05] Lista general**: cuentas SSH, TOKEN y HWID con conexiones y límites explícitos.
- **[06] Clientes / conexiones online**: cuentas conectadas; las que no se pueden comprobar quedan identificadas.
- **[10] Limiter SSH**: activa o desactiva el control de conexiones excedentes.

Ejemplo de un usuario con límite de una conexión y cinco sesiones establecidas:

| Campo | Valor |
|---|---:|
| Conexiones autorizadas | 1 |
| Conexiones establecidas | 5 |
| Conexiones excedentes | 4 |

La cabecera del menú principal y de Gestión de usuarios también usa el conteo compartido. Los excedentes se resaltan en rojo. El encabezado distingue usuarios conectados de conexiones establecidas: dos cuentas con tres conexiones cada una son **2 usuarios y 6 conexiones**.

Las listas mantienen alias, código completo, fecha, días y estado de la cuenta. Las claves internas TOKEN/HWID permanecen ocultas. La vista online tampoco muestra claves SSH. Los recuadros se adaptan a la terminal.

## Reconexiones y límite

El conteo comprueba las sesiones TCP establecidas y reúne los procesos que pertenecen a una misma conexión. Un proceso que quedó después de cerrar la conexión no suma una sesión nueva. No se acumula el historial de reconexiones.

Con el limitador activo, las conexiones permitidas más antiguas se conservan. Una excedente nueva debe continuar por encima del límite durante **20 segundos**, con comprobaciones repetidas, antes de solicitar su cierre individual. Antes de cada cierre se vuelve a comprobar la cuenta, su límite y la identidad de la conexión. Si la anterior ya se cerró y la nueva queda dentro del límite, se conserva la nueva.

Se cuentan **conexiones**, no dispositivos físicos. Una misma IP pública puede corresponder a varios teléfonos o a un proxy. Si el sistema todavía conserva dos conexiones como establecidas, pueden aparecer dos hasta que detecte el cierre; agruparlas por IP ocultaría conexiones reales. El margen de reconexión no sustituye esa comprobación.

Un límite configurado en cero se presenta como **Sin límite**. Cuando los datos no se pueden comprobar, se indica **Sin verificar** y no se ejecutan cierres basados en esa información.

## Alcance y preservación

- SSH y Dropbear comparten el conteo con las listas y los CheckUser propios de N3N3. Los accesos `limiter` y `droplimiter` usan el mismo motor para evitar decisiones contradictorias.
- En Dropbear antiguo que mantiene sus procesos como root, se verifica la autenticación con los datos confiables del journal: proceso, arranque, momento y dirección de la conexión. Si no existe evidencia suficiente, la cuenta queda sin verificar. No se habilitan servicios de registro ni se modifica la configuración de Dropbear.
- OpenVPN puede mostrarse a partir de su estado reciente. Esta entrega no ejecuta cierres generales de usuarios OpenVPN: cuando no se puede cerrar una sesión individual con seguridad, queda pendiente de revisión.
- Los cuatro CheckUser propios conservan autenticación, días, fecha y límite del arreglo v7.21: PanelWEB2, SSL, 2052 principal y 2052 compatible. Se actualiza su lectura de conexiones; el total de 2052 principal usa una sola captura por petición.
- CheckUser externos App/4G conservan su código anterior; esta entrega no modifica esos programas externos.
- Se conservan las mejoras previas de listas, Rufus, bots, optimización y la activación voluntaria de IA.

## Actualizar

1. Actualizá el Manager con el paquete completo v3.71.
2. Actualizá N3N3 en las VPS a v7.22 desde el procedimiento habitual.
3. Revisá el informe de impacto y abrí una sesión SSH nueva para cargar el menú actualizado.
4. Entrá en [05] y [06]. Si querés aplicar el límite, verificá que [10] esté activo.

La actualización comprueba las dependencias nuevas antes de reemplazar sus accesos. Los CheckUser propios activos se recargan para usar el nuevo conteo; los detenidos permanecen detenidos. El servicio propio del limitador se recarga únicamente si ya estaba activo. No se activa por defecto.

Una instancia antigua del limitador que corre de forma independiente, por ejemplo en `screen`, puede quedar **PENDIENTE** en el informe. En ese caso, desactivá y volvé a activar [10] desde el menú nuevo y repetí la verificación. Las unidades personalizadas se conservan para revisión.

El informe continúa disponible en **[22] → [04] → [03] Último resultado**. También se puede consultar el diagnóstico, sin activar ni detener servicios:

```bash
python3 /bin/n3n3_limiter_refresh --check
python3 /bin/n3n3_checkuser_refresh --check
python3 /bin/n3n3_connection_limiter.py --status
```

## Validación

Las pruebas utilizan cuentas, procesos, conexiones y servicios simulados en archivos temporales. Cubren reconexiones, procesos duplicados, misma IP con varias sesiones, TOKEN/HWID, límite cambiado durante una comprobación, procesos reutilizados, servicio detenido, actualización parcial y preservación de CheckUser.

El detalle de resultados y la validación de los ZIP completos se incluyen en `VALIDACION_v7_22.txt`. No se desplegó esta entrega en una VPS ni se terminaron sesiones reales durante estas pruebas; falta la comprobación de conexión desde la app en tu instalación.
