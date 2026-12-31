# V-4.1 - Fix visual menú en Termius móvil

- Se corrigió el redibujado por SIGWINCH en `Modulos/menu`.
- En clientes móviles como Termius, al abrir teclado o cambiar tamaño de pantalla se podía imprimir un encabezado extra arriba del menú.
- Ahora el trap solo actualiza el ancho de terminal y no imprime el encabezado desde segundo plano.
- No se tocaron usuarios, licencias, backups, módulos, herramientas, tráfico GB ni actualización GitHub.
