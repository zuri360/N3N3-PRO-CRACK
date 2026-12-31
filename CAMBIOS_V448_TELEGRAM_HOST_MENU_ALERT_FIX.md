# V-4.49 Telegram Host/Menu/Alertas FIX

- Corrige Host Custom en Bot Telegram: ahora siempre entrega dominio:puerto@usuario:clave limpio.
- Host Custom ahora sale en bloque copiable igual que el payload.
- Corrige botón Comprar: acepta callback con datos del usuario y arranca compra guiada.
- Estado del cliente ya no muestra IP de VPS; muestra estado de pago/compra/renovación.
- Agrega Ayuda/Soporte en botones, comandos y fallback inteligente.
- Si el cliente escribe cualquier cosa, el bot guía hacia comprar, renovar, planes, estado o soporte.
- Al pedir soporte, alerta al dueño por los canales configurados.
- Alerta del menú principal identifica origen: VENT TGRAM / VENT WHATS.
- Agrega acceso rápido [25] AUTORIZAR VENTAS cuando hay ventas pendientes.
- Mejora KEY-CODE y mantenimiento programado en cabecera.
- Mejora listados de ventas pendientes/clientes con tabla encuadrada y estilo más pro.
