# V-1.79 - Speedtest oficial seguro

- Solo se modificó `Modulos/n3n3_speedtest`.
- Mantiene uso de Ookla oficial `/usr/bin/speedtest`.
- Evita mensajes `Killed` en pantalla.
- Usa timeouts reales sin dejar procesos colgados.
- Reinstala Ookla oficial una sola vez si está roto o no responde.
- Todos los comandos de apt/curl tienen timeout.
- Limpia procesos colgados al cancelar con CTRL+C.
