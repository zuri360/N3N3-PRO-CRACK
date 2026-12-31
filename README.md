# Entrega actual: N3N3-IA-PRO v7.31

Limpieza post-actualización silenciosa; menú de limpieza manual sin cambios.
El ENTER de cierre de la actualización se conserva. Ver `CAMBIOS_v7_31.md`.

---

# Versión actual: N3N3-IA-PRO v7.19

Actualización con dependencias faltantes únicamente, conservación de servicios y registro de fallos.
Ver `ACTUALIZACION_v7_19.md` para actualizar y diagnosticar una VPS afectada.

# N3N3-IA-PRO v7.13

Actualización con verificación compacta e informe persistente de todas las mejoras.
El resultado distingue componentes correctos, ausentes y pendientes. Conserva
Rufus SSH/HWID y las reparaciones previas de WhatsApp.

Informe: **[22] → [04] → [03] ULTIMO RESULTADO**.
Ver `CAMBIOS_v7_13_MANAGER_v3_57_IMPACTO.md` para actualizar y consultar el detalle.
El historial anterior se conserva como referencia.

# N3N3-1A-PR0-CODE

Instalador recomendado: `N3N3-PRO`

# N3N3-1A-PR0

**Versión actual:** v7.12 N3N3-1A-PR0-CODE 🚀

```text
╔════════════════════════════════════════════════════════════╗
║                    N3N3-1A-PR0                            ║
╠════════════════════════════════════════════════════════════╣
║   Panel premium para gestión SSH, WebSocket, túneles       ║
║   UDP, BadVPN, usuarios, backup y mantenimiento VPS.       ║
╚════════════════════════════════════════════════════════════╝
```

**N3N3-1A-PR0** es un script de administración para VPS orientado a gestión de usuarios SSH, métodos de conexión, redireccionamiento Python/WebSocket, BadVPN, CheckUser, backup, tráfico y mantenimiento programado.

Desarrollado y personalizado por **El NeNe-Pro**.

📲 **Telegram:** [@El_NeNe_Sando](https://t.me/El_NeNe_Sando)  
🌎 **Servicios:** venta de VPS Argentina, Chile, Brasil y dominios CloudFront con Backend.

---

## 📦 Repositorio oficial

Repositorio principal actual:

```text
eze1087/EL-N3N3-IA-PRO-CODE
rama: main
```

Ruta RAW principal:

```text
https://raw.githubusercontent.com/eze1087/EL-N3N3-IA-PRO-CODE/refs/heads/main/
```

> Si tenías una VPS instalada apuntando al repo viejo `eze1087/SSHPLUS`, actualizá una vez el módulo `/bin/attscript` desde el repo nuevo y luego usá `[16] ACTUALIZAR GITHUB`.


## ✨ Características principales

- Gestión de usuarios SSH.
- Creación de usuarios de prueba.
- Renovación, eliminación, bloqueo y cambio de límites.
- Monitor de usuarios online.
- Lista general de usuarios.
- Usuarios por Token / HWID.
- Monitor de tráfico por usuario.
- Contador global de tráfico configurable.
- Redireccionamiento Python / PDirect / WebSocket.
- Autostart para redireccionamiento al reiniciar VPS.
- Liberación de puertos 80/443.
- Permisos UFW para puertos activos.
- Reinicio/fix SSH y Dropbear.
- BadVPN UDPGW integrado.
- Método UDP AGN.
- CheckUser 4G, GLTunnel y CheckUser 2052.
- Backup clásico compatible con SSHPlus.
- Backup extendido con configuraciones del servidor.
- Restauración básica compatible.
- Mantenimiento programado: refresco RAM, reload/restart y logs.
- Actualización desde GitHub con selección de rama.
- Panel visual estilo tech con versión, IP, puertos activos, estados y consumo.
- Seguridad IA por niveles `SEG MON`, `SEG AUTO` y emergencia `SEG MAX`.
- Registro de actividad por metadatos, Fail2ban y bloqueos nftables aislados.
- Alertas críticas con confirmación, lista segura, auditoría y diagnóstico para hosting.
- Seguridad IA con activación completa en un paso, eventos explicados y separación
  entre clientes locales e IP externas.
- Bot Admin con autodetección de HWID de 3 a 128 caracteres y alias TOKEN/HWID online.
- Usuarios TEST con instalación/activación automática de `atd` y rollback seguro.

---

## 🖥️ Sistemas recomendados

- Ubuntu 20 x64
- Ubuntu 22 x64
- Debian 10 x64
- Debian 11 x64

> Recomendado: **Ubuntu 20/22 x64** para mejor compatibilidad.

---

## ⚡ Instalación

Ejecutar como **root**:

```bash
rm -f N3N3-PRO
apt update -y
apt install wget curl sudo unzip zip -y
wget -O N3N3-PRO https://raw.githubusercontent.com/eze1087/EL-N3N3-IA-PRO-CODE/refs/heads/main/N3N3-PRO
chmod 777 N3N3-PRO
GITHUB_REPO=EL-N3N3-IA-PRO-CODE GITHUB_BRANCH=main bash ./N3N3-PRO
```

Después de instalar, entrar al panel con:

```bash
menu
```

---

## 🔄 Actualizar desde GitHub

Desde el panel principal usar:

```text
[16] ACTUALIZAR GITHUB
```

El actualizador permite elegir rama, compara la versión instalada con GitHub y aplica los módulos directamente en `/bin` sin borrar usuarios ni configuraciones.

Actualización forzada del actualizador:

```bash
wget -O /bin/attscript https://raw.githubusercontent.com/eze1087/EL-N3N3-IA-PRO-CODE/refs/heads/main/Modulos/attscript
chmod 755 /bin/attscript
/bin/attscript
```

---

## 📌 Menú principal

```text
[01] GESTION DE USUARIOS      [09] LIMITER SSH
[02] MODO DE CONEXION         [10] BACKUP DE USUARIOS
[03] MENU CHECKUSER           [11] RESTAURAR BACKUP
[04] SPEEDTEST                [12] HERRAMIENTAS
[05] OPTIMIZAR VPS            [13] BADVPN
[06] TRAFICO DE RED           [14] CONTADOR TRAFICO
[07] MANTENIMIENTO            [15] MAS OPCIONES >>>
[08] BANNER                   [16] ACTUALIZAR GITHUB
```

---

## 👥 Gestión de usuarios

Incluye:

- Crear usuario.
- Crear test.
- Eliminar usuario.
- Usuarios online.
- Renovar usuario.
- Cambiar límite.
- Cambiar clave.
- Eliminar vencidos.
- Lista de usuarios general.
- Bloquear / desbloquear.
- Token / HWID.
- Tráfico por usuario.

---

## 🌐 Modo de conexión

Incluye control y visualización de:

- OpenSSH.
- Squid Proxy.
- Dropbear.
- OpenVPN.
- Proxy Socks / Python.
- SSL Tunnel.
- SSLH Multiplex.
- Chisel.
- SlowDNS.
- V2Ray.
- Trojan-Go.
- WebSocket / Redireccionamiento Python.
- BadVPN.
- Método UDP AGN.
- Panel Web V2Ray.
- Menú Apache.

---

## 🧩 Redireccionamiento Python / PDirect

Permite configurar redirecciones tipo:

```text
PY:80 -> 127.0.0.1:22
PY:8080 -> 127.0.0.1:5081
```

Opciones incluidas:

- Crear redirección.
- Editar puerto de escucha.
- Editar puerto destino.
- Habilitar autostart al reinicio.
- Deshabilitar autostart.
- Firewall UFW para puertos activos.
- Liberar puertos 80/443.
- Reiniciar SSH / Dropbear con fix de puerto 22 y root directo.

---

## 🛰️ BadVPN UDPGW

BadVPN integrado con:

- Activar puerto 7300.
- Activar puerto personalizado.
- Reiniciar BadVPN.
- Detener/deshabilitar.
- Ver logs.
- Estado visual en el menú con indicador activo/inactivo.

---

## 💾 Backup mejorado

El backup mantiene compatibilidad con SSHPlus clásico y además guarda configuraciones extendidas:

- Usuarios del sistema.
- Contraseñas cifradas.
- Grupos.
- Fechas de vencimiento.
- Límites de conexión.
- Configuraciones SSHPlus.
- SSH, Dropbear, Squid, Stunnel, OpenVPN.
- BadVPN, UDP AGN, CheckUser 2052.
- Banners.
- Certificados importantes.
- Cron root.
- Servicios systemd relacionados.
- `/etc/autostart` y configuraciones útiles.

Ruta de backups:

```text
/root/SSHPLUS_BACKUPS
```

---

## 🧰 Mantenimiento programado

Incluye:

- Refresco de RAM inmediato.
- Reload/restart SSH y Dropbear.
- Reinicio de servicios principales.
- Programación automática cada 6, 12 o 24 horas.
- Desactivar mantenimiento programado.
- Ver estado y logs.

Log:

```text
/var/log/sshplus_mantenimiento.log
```

---

## 📊 Tráfico

El panel muestra consumo global:

```text
RED DOWN / UP
```

También incluye:

- contador configurable por cantidad de días.
- reinicio manual del contador.
- monitor de tráfico por usuario.
- exportación CSV.

---

## 🧑‍💻 Contacto y servicios

**El NeNe-Pro**

- Telegram: [@El_NeNe_Sando](https://t.me/El_NeNe_Sando)
- Venta de VPS Argentina.
- Venta de VPS Chile.
- Venta de VPS Brasil.
- Dominios CloudFront.
- Backend y soporte técnico.

---

## ⚠️ Aviso

Este script debe usarse únicamente en VPS propias o servidores donde tengas autorización de administración. El usuario es responsable del uso que le dé al panel y a sus configuraciones.

---

## 🏷️ Versión

```text
v7.07 N3N3-1A-PR0-CODE
```

## V-1.78 N3N3-1A-PR0-CODE

- Pantalla de detección de base `usuarios.db` mejorada y traducida al castellano argentino.
- Opciones claras para mantener datos actuales o crear una nueva base con respaldo automático.


## V-1.78 N3N3-1A-PR0-CODE

- Corrección visual del título: fondo azul, letras blancas y bordes alineados.
- Aplicado en menú principal y submenús con la UI común.


## Licencia CODE-KEY / Manager

Desde la versión **V-1.78 N3N3-1A-PR0-CODE**, el script puede enlazarse con **N3N3-IA-PRO-MANAGER** para validar CODES vendidos.

- Pide CODE antes de instalar.
- Valida contra tu VPS Manager.
- Al abrir `menu`, revisa si la licencia sigue activa.
- Instala chequeo automático cada 3 horas.
- Si el CODE está bloqueado, el panel no permite usar el script y muestra: `Licencia desactivada por el administrador. Contactá a @El_NeNe_Sando.`

Instalación con URL del Manager:

```bash
N3N3_MANAGER_URL="http://IP-DE-TU-MANAGER:8088" bash ./N3N3-PRO
```


## V-1.42 - CheckUser principal integrado

- CheckUser-Go integrado como opción principal del MENÚ CHECKUSER.
- Propaganda externa removida del módulo integrado.
- CHECKUSER 4G se ejecuta directamente, compatible con binarios.
- AUTO MENU ahora usa arranque seguro con watchdog suave para evitar cuelgues al iniciar sesión.


## Conexión Manager

La opción `[17] CONEXION MANAGER` permite ver la última KEY-CODE instalada, validar el estado de la licencia, comprobar conexión con el servidor Manager, insertar una nueva KEY-CODE y contactar a @El_NeNe_Sando. El encabezado muestra `MANG:(◉) 3hs` cuando la comunicación/licencia está OK y `MANG:(○) 3hs` cuando no hay comunicación reciente.


## V-1.57 - CheckUser App Personalizada

- Se agrega `checkuser_app` como CheckUser principal para app personalizada.
- El submenú **MENÚ CHECKUSER** ahora deja como principal `CHECKUSER APP PERSONALIZADA 2052`.
- El módulo instala el CheckUser en puerto 2052, permite otro puerto, ver logs, endpoints y detener/deshabilitar.
- La instalación queda integrada al estilo N3N3-1A-PR0 y sin mostrar propaganda externa como pantalla principal.


## V-1.57 - CHECK2052 App status fix

- El menú principal ahora marca `CHECK2052 (◉)` cuando está activo el CheckUser App Personalizada (`checkuser.service`).
- Se mantiene compatibilidad con CheckUser integrado y legado.

## V-4.88
- Menú Importar Backups Multi-Script rediseñado con estilo N3N3: recuadro, líneas, opciones alineadas y prompt principal.


## V-4.89 - menu-organizacion-bots-seguridad-backup-ia
- Menú principal reorganizado:
  - [21] ahora es BOT/S INTEGRACION.
  - [22] ahora es OPTIMIZAR VPS / MAS OPCIONES.
  - [25] ahora es SEGURIDAD.
  - AUTORIZAR VENTAS queda en [26] cuando haya ventas pendientes.
- BOT/S INTEGRACION agrupa Bot WhatsApp SSH, Bot Telegram SSH, Bot Reventa Telegram-WA y Reseller.
- SEGURIDAD agrupa bloquear usuario, bloquear sitios, info VPS, firewall, bloquear torrent, anti-DDoS y clave root.
- OPTIMIZAR VPS / MAS OPCIONES agrupa speedtest, trafico, TCP/BBR, DNS, procesos, swap, reinicios y herramientas extra.
- MAS OPCIONES queda dentro de OPTIMIZAR VPS / MAS OPCIONES y se le quitaron las opciones movidas para evitar duplicados.
- BADVPN UDP se quitó de MAS OPCIONES porque ya existe en otra opción del script.
- BACKUP Y RESTAURACION: cada opción muestra asistencia breve IA con resumen de utilidad y recomendación antes de ejecutar.


## V-4.90 - Reseller Branding + Bot Telegram Pro
- RESELLER ahora controla alias/contacto y conserva branding en actualizaciones.
- Bot Telegram SSH integrado con botones en dos columnas y ayuda/volver en filas largas.


## V-4.91 - ACTUALIZAR SIST OP
- Nueva opción [23] ACTUALIZAR / MANAGER → [03] ACTUALIZAR SIST OP.
- Actualización silenciosa de Ubuntu/Debian con barra verde profesional y log técnico.


## V-4.92 - UPDATE SIST OP AUTOFIX
- Corrige [23] → [03] para que Actualizar Sist Op funcione aunque el módulo no se haya copiado a /bin.


## V-4.93 - UPDATE SIST OP UI PRO
- Pantalla de Actualizar Sist Op rehecha con barra estilo instalador N3N3, verde, fija y profesional.


## V-4.94 - UPDATE SIST OP FORCE UI
- Fuerza reinstalación de update_sist_op para no usar módulos viejos en /bin y corrige barra rota.


## V-4.95 - BOT 2 COLUMNAS / LIMITADOR / POPUP PRO
- Bot Telegram SSH integrado en 2 columnas en submenús.
- Limitador de velocidad en Optimizar VPS / Mas Opciones.
- Banner Popup Conexion Pro self-contained.


## V-4.96 - POPUP SEGURO OPTIMIZADO
- Popup Conexión PRO revisado: no abre puertos, no toca firewall, sin descargas externas, con estado/puertos.


## V-4.97 - POPUP DROPBEAR/PAM
- Popup Conexión PRO usa la misma sesión SSH/Dropbear vía PAM cuando esté disponible, sin puertos nuevos, con reseller editable.


## V-4.98 - POPUP UI N3N3 REFORZADO
- Menú Banner / Popup Conexión PRO reforzado con estilo visual N3N3 incluso si falla la carga de UI común.


## V-4.99 - LIMITADOR UI N3N3 REFORZADO
- Limitador de velocidad con estilo visual del menú principal, fallback UI, estado/puertos e info.


## V-5.00 - IMPACTO UPDATE REAL
- Nuevo [23] → [04] VERIFICAR IMPACTO para detectar si GitHub/Manager aplicó realmente banner, popup, limitador y bot Telegram.


## V-5.01 - OPTIMIZAR VPS UI PRO
- Barra y pantalla de Optimizar VPS rehecha con estética profesional tipo instalación N3N3.


## V-5.02 - ACTUALIZACION: REPARAR SOURCES + IMPACT FIX
- REPARAR SOURCES / APT movido a [23] ACTUALIZAR / MANAGER.
- VERIFICAR IMPACTO con autofix embebido si falta el módulo en /bin.


## V-5.03 - LIMITADOR AUTOFIX + MENU REAL
- [05] Limitador Velocidad ahora tiene autofix embebido si falta /bin/limitador_velocidad.
- Repara el menú de Optimizar VPS quitando Reparar Sources de ahí.


## V-5.04 - UPDATE AUTOIMPACTO SILENCIOSO
- El actualizador verifica impacto real después de actualizar y dispara autoimpacto silencioso si detecta módulos viejos/faltantes.


## V-5.05 - BANNER MJS / POPUP AUTH PAM
- [18] renombrado a BANNER MJS/CONEXION.
- Popup Conexión PRO ahora usa pam_exec stdout en auth/account/session para HTTP Custom/OpenSSH/Dropbear sin abrir puertos.
- Se mantiene popup de actualización 1 instalar / 2 más tarde.


## V-5.06 - MINI BANNER CENTRADO / COLORES
- Mini banner POPUP PRO centrado por líneas con `<br>` para HTTP Custom.
- Submenú permite ver mini banner, editar reseller, colores y formato sin tocar conexión.


## V-5.07 - MINI BANNER EN CADA CONEXION
- Mini banner POPUP PRO: se eliminó anti-duplicado por tiempo y queda en PAM account para mostrarse en cada conexión sin duplicarse.


## V-5.08 - MINI BANNER CENTRADO / TRAFICO REAL
- Mini banner POPUP PRO: centrado por padding HTML, sin exponer IP, con Límite y cuota/tráfico real cuando exista.


## V-5.09 - MINI BANNER CUSTOM PRO
- Mini banner renombrado, centrado por línea, sin IP, sin etiqueta RESELLER, con Conexiones 01/X y cuota normal infinito/GB restante.


## V-5.10 - MINI BANNER CONSUMO MB/GB
- Mini banner CUSTOM PRO: el consumo ahora se muestra siempre en MB/GB, nunca en bytes crudos.


## V-5.11 - MINI BANNER PLANTILLA PRO HTML
- Mini banner CUSTOM PRO: plantilla PRO HTML centrada como principal y plantilla clásica como secundaria.


## V-5.12 - MINI BANNER SYNC TRAFICO REAL
- Mini Banner Custom Pro: sincroniza consumo con Tráfico Real por Usuario cada 2 minutos editable y desde opción [3] del tráfico.


## V-5.13 - BANNER STATUS VERDE + AUTOSTART
- [18] marca activo si hay Banner MJS o Mini Banner Custom Pro. Autostart seguro para ambos tras reinicio.


## V-5.14 - UPDATE IMPACT / POPUP FIX
- Corrige verificador viejo V-5.00 embebido en menú/instalador y evita popup repetido por versión/cache vieja.


## V-5.15 - TRAFICO REAL / MODO CONEXION FIX
- Restaura funciones de tráfico real y blinda Modo de Conexión para no caer al menú viejo portugués; Dropbear con menú N3N3.


## V-5.16 - CONEXAO VIEJO NEUTRALIZADO
- /bin/conexao deja de abrir el menú viejo portugués y redirige al menú MODO DE CONEXION N3N3; legacy queda respaldado.


## V-5.17 - MODO CONEXION N3N3 FULL
- Menús propios N3N3 para las opciones de conexión, sin menús viejos/propaganda ni portugués.


## V-5.18 - IA + AUTO FIX WEBSOCKET + WEB REMOTE CONTROL
- IA con texto pro, Auto Fix WebSocket en Modo de Conexión y Web Remote Control protegido en Bot/S Integración.


## V-5.19 - WEB REMOTE CONTROL PRO + SSL
- Panel web protegido con administración de usuarios SSH/GB y dominio SSL HTTPS editable desde [21] WEB REMOTE CONTROL PRO.


## V-5.20 - WEB REMOTE CONTROL TOTAL PRO
- Panel web con login profesional, control total de usuarios/servicios/módulos y fallback de impacto para instalar al primer intento.


## V-5.23 - WEB REMOTE UI / MENU N3N3 FIX
- Control Total y Menú N3N3 web con botones reales, salida limpia sin ANSI y vista más profesional.

## V-5.44 - UPDATE DETECT FIX + WEBREMOTE LOGO/TRAFICO
- Hotfix para detección de versión en GitHub: se actualizan VERSION/versao/Modulos/versao/Install/versao/Sistema/versao.
- Se mantienen los cambios de logo web y tráfico real ordenado.

## V-5.44 - HEADER ESTADO LIMPIO
- Header del menú principal más limpio: estados y ventas solo si están activos.
- TOTAL sin palabra USUARIOS y contador BLOQUEADOS.


## V-5.44 - UI global compacta
- Recuadros compactos y alineados aplicados a menús/submenús con UI propia.
- Refuerzo de carga global de n3n3_ui.


## V-5.44
Revisión final estética y control pre-GitHub: UI compacta segura, opciones sin cortes y saneo de redirector legacy.


## V-5.44 QA FUNCIONES SENSIBLES
- Revisión final preventiva de actualizaciones, popup, usuarios por Gigas, Mini Banner Custom Pro y tráfico por usuario.
- Refuerzo del verificador de impacto para módulos GB y attscript.

## V-5.44 - UI Termius dos columnas y ancho dinámico PRO
- Recuadro dinámico aprovecha mejor el ancho real del terminal.
- Menús mantienen dos columnas si las opciones entran completas.
- Ajuste visual, sin tocar funciones sensibles.


## V-5.44 - Custom Archivo para Bots

Se agregó entrega Custom Archivo para Telegram y WhatsApp: Host + archivo Custom/link + indicaciones editables, manteniendo Custom Payload y App Personalizada.


## V5.42
Bots Telegram/WhatsApp separados por método de entrega, con menú central PRO y servicios independientes.

## V5.42 - Guía/Video cliente por método Bot Telegram y WhatsApp

- Video guía activable por método, con link editable.
- Indicaciones editables por método de entrega.
- Limpieza de etiquetas redundantes en menús principales de configuración.

## V-5.44 - TOKEN / ADMIN / CONFIG POR METODO
- Cada bot/método mantiene su propia opción [01] de configuración.
- Telegram: TOKEN / ADMIN / CONFIG.
- WhatsApp: QR / ADMIN / CONFIG.
- Sin tocar lógica sensible.


## V5.42 - Menús por método sin redundancias
- Limpieza visual de nombres internos en Telegram/WhatsApp para evitar opciones que parezcan repetidas.
- Cada método conserva su propia configuración independiente.


## V5.44 - Ventas y precios compartidos por métodos
- Unifica la configuración comercial compartida por los tres métodos de Telegram y WhatsApp.
- Mantiene separada la configuración técnica de cada bot/método.

## V5.45 - Reventa permisos por bot/método
- Telegram: revendedores por ID + @username, con permisos por método: payload, custom_file, app o all.
- WhatsApp: revendedores por número + alias, con permisos por método: payload, custom_file, app o all.
- Ventas/precios/pagos siguen compartidos; token/QR/config/logs siguen separados por método.


## V5.49
QA de navegación completa de bots Telegram/WhatsApp y protección de retorno en submenús.

## V5.49
- Precios por método/bot en Telegram y WhatsApp.
- Clientes, ventas, pendientes, validaciones y reventas compartidas entre métodos.
- Listados de ventas con bot/método de origen.
- Menú secundario reforzado para mantenerse en dos columnas con zoom moderado.


## V5.57 - Impacto local sin Manager

- Agregado `N3N3_LOCAL_IMPACT_V552.sh`.
- Forzar impacto usa cache local antes de Manager/GitHub.
- Soluciona fuente remota vieja/incompleta.


## V-6.07 R24
- Actualización del script directa desde GitHub. Manager solo respaldo opcional, no obligatorio en cada versión.

## V-6.07 R25
- Fix impacto de versión /bin/versao y fuente de actualización GitHub primero.
