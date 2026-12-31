# Modo VPS Liviana — N3N3-IA-PRO v7.20

Continúa la v7.19 e incorpora un perfil opcional para VPS con pocos recursos,
especialmente 1 GB de RAM y 1 núcleo. La actualización instala la opción;
el administrador decide cuándo activarla.

## Uso desde el script

1. Abrir `menu`.
2. Entrar en **[21] OPTIMIZAR VPS PRO**.
3. Elegir **[22] MODO VPS LIVIANA**.
4. Elegir **[01] ACTIVAR VPS LIVIANA** y pulsar Enter.

El mismo panel permite **[02] DESACTIVAR Y RESTAURAR** y **[03] VERIFICAR
ESTADO**. Muestra la memoria disponible, swap, acciones aplicadas, componentes
conservados y ajustes pendientes. El perfil persiste entre reinicios.

## Qué optimiza

| Componente | Efecto mientras el perfil está activo |
|---|---|
| Mantenimiento N3N3 | Evita vaciar cachés útiles, forzar compactación de memoria y recargar periódicamente los servicios. |
| Limpieza heredada `ackclear` | Omite sus limpiezas de caché, vecinos de red y registros. |
| Tareas auxiliares del sistema | Puede pausar noticias de bienvenida, actualización del índice de manuales y reportes de fallos, si existen y sus unidades originales no tienen personalizaciones o dependencias protegidas. |
| Actualizaciones automáticas APT | Reduce la prioridad de CPU y disco en sus próximas ejecuciones; conserva su programación y las actualizaciones de seguridad. |
| Swap existente | La reutiliza sin cambiarla ni eliminarla al desactivar el perfil. |
| VPS sin swap | Puede crear 1 GiB de swap propia cuando las condiciones de RAM, disco, permisos y sistema de archivos lo permiten. |

El perfil no instala programas ni incorpora un proceso permanente de monitoreo.
Conserva SSH, VPN, Claro/BHTTP/HCR, CheckUser, bots, vencimientos, cuotas,
licencias, clientes y copias de seguridad. Las recargas manuales del
administrador siguen disponibles. No cambia firewall, DNS ni parámetros TCP.

## Desactivación y restauración

Antes de cambiar un componente, guarda su estado. Al desactivar restaura los
cambios propios y conserva modificaciones externas que detecte, señalando el
conflicto para revisión. Repetir la activación no debe reemplazar el respaldo
original del perfil activo.

La swap creada por el perfil se retira únicamente si hay memoria disponible
suficiente para hacerlo. Si la VPS está bajo presión, el panel indica una
**restauración pendiente** y conserva esa swap. Se puede volver a elegir
Desactivar cuando haya memoria suficiente. Nunca retira otra swap ni fuerza
su eliminación.

La creación automática se limita a VPS de hasta 2 GiB de RAM, raíz ext4 o XFS
con escritura, permiso para swap y espacio para 1 GiB más una reserva libre
de 1 GiB. Configuraciones incompatibles o ambiguas se conservan y explican
en el resultado. Si ya existe swap configurada, se evita crear otra.

## Comprobación y alcance

La comparación de memoria antes/después es una medición puntual: puede variar
porque los clientes y procesos siguen trabajando. Este perfil reduce trabajo
auxiliar y proporciona margen de memoria cuando es posible; la capacidad real
continúa dependiendo de las conexiones, aplicaciones, CPU y almacenamiento.

Se valida mediante sistemas de archivos y comandos simulados, incluyendo fallos
de activación, restauraciones parciales, cambios externos, swap preexistente y
terminales angostas. Las cifras y el resultado final del paquete se entregan
en su informe de validación. Esta nueva opción no se ha activado en la VPS de
Julieta como parte de la preparación de estos ZIP.

## Fundamento técnico

Linux administra automáticamente las cachés y advierte que vaciarlas puede
incrementar el trabajo de CPU y disco al reconstruirlas. Por eso el perfil
evita esa tarea periódica. [Documentación de memoria del kernel Linux](https://www.kernel.org/doc/html/latest/admin-guide/sysctl/vm.html#drop-caches).

Las prioridades de ejecución se aplican mediante opciones de servicio de
systemd a tareas auxiliares futuras. [Manual de systemd distribuido por Debian](https://manpages.debian.org/bookworm/systemd/systemd.exec.5.en.html).

## Distribución

- N3N3-IA-PRO **v7.20**.
- Manager **v3.69**, con el mismo N3N3 completo en sus copias de distribución.
- Backend **v5.55**, conservado.

Incluye las reparaciones anteriores de actualización v7.19, listas TOKEN/HWID,
WhatsApp, compatibilidad Rufus y organización del Manager.
