# Auditoría del bot WhatsApp N3N3 v4.51

> Antecedente: este informe corresponde al parche aislado v4.51 anterior. La conservación de 693/693 y 945/945 archivos describe aquella auditoría, no la presente actualización completa. Para v7.10/v3.54, consultar `CAMBIOS_v7_10_MANAGER_v3_54_WHATSAPP.md`. Las referencias a README y SOURCE_PRESERVATION pertenecen al ZIP del parche.

Entrega aislada desde N3N3 v7.09 / Manager v3.53. El cambio se limita a `n3n3_whatsapp_ssh_bot`, `botwa`, `initbotwa` y las copias instaladas del runtime WhatsApp. El instalador incluye lista cerrada de destinos, respaldo y rollback.

## Resultado comprobado

**201 pruebas automáticas aprobadas.** Se evaluó la lógica real del bot con efectos externos sustituidos por simulaciones. SQLite y el bloqueo entre procesos sí se ejecutaron de forma real sobre archivos temporales. No se conectó WhatsApp ni se actuó sobre cuentas o servicios de una VPS real.

| Conjunto | Casos aprobados | Qué comprueba |
|---|---:|---|
| Cuentas | 47 | Altas, duplicados reales/falsos, error de comandos, rollback de altas, renovaciones, contraseñas, límites y vencimientos. |
| Concurrencia | 6 | Tres procesos conservan 36 filas; espera al dueño activo; recuperación tras muerte del proceso; liberación y permisos del bloqueo. |
| Comercio | 54 | SQLite, doble confirmación, créditos, pagos, propiedad, comprobantes y sincronización de cuentas del administrador. |
| Conexión | 38 | Permisos exactos, LID, perfiles, sesión, QR, errores de envío, cola, cron, apagado y salida de asistentes. |
| Correo y menús | 14 | Cuentas de correo dedicadas, protección de root/SSH, SMTP literal, selección de planes y saltos de línea. |
| Configuración | 10 | Guardado atómico, datos inválidos, claves compartidas, aislamiento de perfiles, selección de ventas y wrappers. |
| Instalador | 32 | Rutas reconocidas, sesiones anteriores, archivos ajenos, estados de servicios, fallo de actualización y rollback. |

Además se validaron la sintaxis de Bash/Node/Python, la identidad entre el runtime separado y el incluido en el módulo, y el rechazo del instalador cuando falta flock.

## Errores relevantes reparados

1. Una consulta de usuario ausente devolvía texto de error, y ese texto se tomaba como cuenta existente. Las funciones ahora distinguen ausencia, presencia y fallo de herramienta.
2. Había operaciones que anunciaban éxito sin comprobar `useradd`, `chpasswd` o `usermod`. Se verifica el código de salida y se conserva un error explícito si una operación quedó incompleta.
3. La limpieza comparaba fechas de presentación con fechas ISO. Se verifica la expiración de Linux bajo el mismo bloqueo que usan las renovaciones.
4. Las ventas y los créditos carecían de coordinación suficiente entre cron, consola y otros perfiles. Las reservas y la confirmación se hacen con transacciones y estados persistentes.
5. Mercado Pago se aceptaba solo por estado aprobado. Se cotejan el pago y la venta antes de aprovisionar; los registros históricos insuficientes quedan para revisión manual.
6. La autorización usaba coincidencia por sufijo de número; un revendedor podía operar cuentas ajenas. Se exige identidad exacta y propietario comprobado.
7. El runtime leía siempre una ruta de configuración fija. Ahora selecciona la configuración del perfil y conserva la identidad LocalAuth anterior mediante una vinculación explícita cuando es necesario.
8. La consola numeraba ventas de nuevo a antiguo, pero las seleccionaba al revés. El número se resuelve contra la misma lista que se mostró.
9. Detener/reparar usaba procesos o carpetas demasiado generales. Cada acción apunta al bot elegido. El visor de QR lee el log al que escribe su servicio.
10. Renovación, clave y límite del administrador dejaban el registro del bot desactualizado. Se sincroniza y se avisa si Linux cambió pero SQLite no pudo guardar.
11. Los asistentes podían retener el estado cuando se escribía `menu`. Se permite salir con `menu` o `cancelar`, conservando las ventas registradas.
12. La creación de correo local podía cambiar la clave de una cuenta existente. Ahora solo administra una cuenta dedicada con identidad comprobada.

## Conservación verificada

La comparación de las bases originales contra los ZIP entregados dio **693/693 archivos de N3N3 idénticos y 945/945 del Manager idénticos**. Ver `SOURCE_PRESERVATION.json`.

El paquete no contiene cambios en puertos, protocolos, redirecciones, licencias, seguridad ni bot Telegram. El parche no ejecuta el instalador general de N3N3 ni `--refresh`.

Al aplicar se reinician únicamente las unidades WhatsApp activas afectadas. No se reinician las conexiones VPN. No se modifica el estado de autoarranque de las unidades durante la aplicación del parche.

El runtime agrega tablas auxiliares propias al arrancar. No elimina las tablas de ventas existentes. El rollback restaura el código y las vinculaciones que agregó; las ventas realizadas posteriormente se conservan.

## Límites y comprobación en producción

Estos resultados **no equivalen a una prueba de envío real**. Falta vincular o confirmar la sesión en la VPS y realizar una interacción desde el teléfono. No se midió carga, RAM o velocidad bajo tráfico real.

La implementación usa WhatsApp Web a través de su biblioteca existente. Se contrastaron [LocalAuth](https://docs.wwebjs.dev/authStrategies_LocalAuth.js.html), la [API del cliente](https://docs.wwebjs.dev/Client.js.html) y los [requisitos de instalación](https://wwebjs.dev/guide/installation). No se actualizaron dependencias de la VPS.

Una venta interrumpida en `PROCESSING` / `FULFILLMENT_REVIEW` no se vuelve a crear automáticamente: el administrador debe comprobar si la cuenta llegó a existir. Una entrega pendiente no significa que falte la cuenta. Los mensajes en cola se reintentan; la consulta de una cuenta existente permite recuperar sus datos sin duplicarla.

El informe específico de comercio incluye las referencias de Mercado Pago y las condiciones de los pagos históricos. `README.md` contiene los comandos de instalación y reversión.
