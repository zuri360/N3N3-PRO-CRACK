# V-1.75 - Speedtest Ookla sin cuelgues

- Se tocó solamente el módulo `Modulos/speedtest`.
- El test oficial de Ookla ahora se ejecuta con timeout propio y no queda clavado.
- Prueba varias sintaxis oficiales: `--format=json`, `-f json` y salida normal.
- Si el binario está roto o se cuelga, repara/reinstala Ookla una sola vez y reintenta.
- Guarda diagnóstico en `/tmp/n3n3_speedtest_ookla.log`.
