# V-1.78 - Fix Speedtest wrapper N3N3

- La opción [04] SPEEDTEST ahora llama /bin/n3n3_speedtest.
- Se evita el conflicto con el binario oficial Ookla /usr/bin/speedtest.
- El módulo Modulos/speedtest ya no se instala desde Install/list/update_manifest para no pisar Ookla.
- El resultado se muestra dentro del recuadro N3N3-IA-PRO con reseller.
- No se tocó otra parte del script.
