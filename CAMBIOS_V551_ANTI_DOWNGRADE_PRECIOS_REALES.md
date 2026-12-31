# V5.57 - Anti-downgrade + precios individuales reales por método

Base: V5.50.

## Corregido
- El verificador/forzado de impacto ya no pisa módulos nuevos con archivos viejos servidos por Manager/GitHub.
- Si la fuente remota trae V5.47/V5.49/V5.50, se rechaza antes de reemplazar `/bin`.
- `attscript` bloquea ejecutar instaladores remotos más viejos que la versión local/esperada.
- `Install/list` ya no vuelve a escribir marcas V5.49 ni V5.47.
- `menu`, `Modulos/menu`, `attscript` y `n3n3_update_impact_check` quedan alineados a V5.57.
- Telegram y WhatsApp limpian restos viejos del archivo compartido para que no pise propaganda, planes, transferencia o Mercado Pago por método.

## Lógica final bots
Individual por plataforma + método:
- Editar propaganda.
- Editar planes/precios.
- Pago por transferencia.
- Mercado Pago / links.

Compartido por plataforma:
- Revendedores.
- Ventas pendientes.
- Ventas de reventa.
- Clientes / ventas.
- Alertas / vencimientos.
- Validaciones y registro de clientes.

## No tocado
- Usuarios.
- Tráfico.
- Mini banner.
- WebRemote.
- Puertos.
- Navegación de bots ya corregida.
- Servicios sensibles generales.
