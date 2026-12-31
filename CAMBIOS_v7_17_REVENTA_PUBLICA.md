# N3N3 v7.17 · WhatsApp v4.54 · Catálogo público de reventa

Base: N3N3 v7.16, confirmada funcionando por el usuario. Conserva usuario/clave, TOKEN y HWID con activación posterior al pago, Mercado Pago ARS/pesos, Rufus, HWID/Exp y todas las reparaciones anteriores.

## Qué cambia

Al escribir **9**, **reventa**, **revendedor** o **precios reventa**, cualquier número puede ver los paquetes de reventa y sus precios. Ya no necesita registrarse como revendedor para consultar el catálogo público.

Los paquetes se toman de **[9] REVENTA / PERMISOS → [04] PRECIOS DE CRÉDITOS**. Se muestran créditos, usuarios habilitados por paquete y precio con moneda. Los planes de 7/15/30 días siguen perteneciendo a la venta individual; no se cambian sus precios.

El catálogo queda **PÚBLICO por defecto**. Se puede cambiar desde **[9] REVENTA / PERMISOS → [05] CATÁLOGO PÚBLICO / PRIVADO**. Esta opción es compartida por los perfiles WhatsApp HOST/PAYLOAD, CUSTOM ARCHIVO y APP. El cambio se aplica al siguiente mensaje sin volver a vincular el QR.

- **Público:** todos ven precios; el visitante recibe la indicación de contactar a soporte para habilitar su reventa.
- **Privado:** solo los revendedores autorizados para ese método ven el catálogo.
- **Revendedor autorizado:** además de los precios, ve su saldo y sus comandos. Escribiendo `creditos` elige y paga un paquete por el flujo existente.

La consulta pública no agrega automáticamente el número a revendedores, no concede créditos, demos ni permisos de creación/renovación/eliminación. Comprar créditos y operar cuentas sigue requiriendo habilitación desde **[01] AGREGAR / EDITAR REVENDEDOR**, con los métodos y permisos que indique el administrador.

Si no hay precios válidos, el bot informa que los paquetes todavía no están configurados. No ofrece planes con precio cero ni inicia pagos desde la consulta pública.

## Instalación

1. Actualizá Manager con el paquete completo v3.62.
2. Actualizá N3N3 a v7.17 en la VPS del bot.
3. Revisá los paquetes en **[9] → [04]** y la visibilidad en **[9] → [05]**.
4. Desde un WhatsApp que no esté registrado como revendedor, enviá `menu` y después `9`.

El módulo y los runtimes existentes reciben WhatsApp v4.54. Los servicios que estaban activos se reinician mediante el actualizador reversible existente; no se instala un bot ausente.

## Validación

144 pruebas aisladas aprobadas: 68 Node y 76 Python. Incluyen el caso de las capturas, catálogo público/privado, restricciones por método, configuración compartida, precios/ofertas, ausencia de permisos automáticos, compra y acreditación de créditos sin duplicación y las regresiones de pagos, TOKEN/HWID, actualización y reporte de impacto.

Pruebas con SQLite temporal real y servicios externos simulados. Sin pagos ni mensajes reales. La VPS del cliente no fue modificada desde este entorno.
