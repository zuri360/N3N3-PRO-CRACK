# V-1.65 N3N3-1A-PR0-CODE

Cambio puntual sobre el módulo `trafico_usuarios`:

- Corrige detección de usuarios online cuando `ss` entrega la información de `users:/pid:/uid:` en líneas separadas.
- Mejora atribución de tráfico TCP/PY/PDirect y BadVPN por IP sin tocar el resto del script.
- Mantiene el consumo no atribuible como `SISTEMA` para que cierre con RED GLOBAL.
- No modifica AUTO MENU, licencias, CheckUser, BadVPN ni otros módulos.
