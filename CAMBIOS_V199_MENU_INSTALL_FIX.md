# V-1.99 N3N3-1A-PR0-CODE

Fix puntual de instalación cuando se usa Manager proxy /dl:

- Plus fuerza RAW_BASE al proxy del Manager si existe N3N3_MANAGER_URL.
- Descarga Install/list con archivo temporal y verifica que no quede en 0 bytes.
- Install/list elimina symlinks rotos/self-loop antes de escribir módulos.
- Fallback instala /bin/menu directo si Install/list falla.
- N3N3-PRO hace reparación final de /bin/menu antes de mostrar error.

No se tocaron funciones de menú, usuarios, tráfico, CheckUser, BadVPN ni reseller.
