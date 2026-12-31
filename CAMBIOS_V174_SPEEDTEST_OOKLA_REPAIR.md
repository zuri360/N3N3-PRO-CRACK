# V-1.74 N3N3-1A-PR0-CODE

Cambio puntual:

- Se corrigió únicamente el módulo `speedtest`.
- Ahora fuerza el uso de Speedtest oficial de Ookla.
- Limpia instalaciones viejas/conflictivas: `speedtest-cli`, `python3-speedtest-cli`, `speedtest` viejo y binarios pip en `/usr/local/bin`.
- Repara APT si hay paquetes a medio configurar.
- Agrega el repositorio oficial de Ookla mediante packagecloud.
- Instala el paquete oficial `speedtest`.
- Ejecuta el test oficial con aceptación automática de licencia/GDPR.
- Si falla, guarda diagnóstico en `/tmp/n3n3_speedtest_ookla.log`.

No se tocaron otros módulos del script.
