# V-6.07 R24 - Script actualiza directo sin actualizar Manager siempre

- El actualizador del script usa GitHub directo para N3N3-PRO, Plus, Install/list y Modulos.
- El Manager queda solo como respaldo opcional si GitHub no entrega instalador válido.
- Cuando la fuente es GitHub, se desactiva N3N3_MANAGER_URL al ejecutar el instalador para evitar que baje módulos viejos del Manager.
- Permite subir cambios del script a GitHub sin tener que regenerar/subir bundle del Manager en cada versión.
- No toca usuarios, bots, licencias, backups, HWID/TOKEN ni tráfico.
