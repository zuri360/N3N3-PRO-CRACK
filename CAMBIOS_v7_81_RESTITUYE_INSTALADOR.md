# Core v7.81 - Restituye el instalador

La v7.80 se publico con un error de empaquetado: los modulos protegidos `install`, `script/install`,
`ssh-plus` y `N3N3-PRO` quedaron reemplazados por el arranque del instalador, y una VPS que actualizaba
a esa version no completaba la instalacion.

La v7.81 vuelve a poner en esos cuatro modulos exactamente el contenido de la v7.79, verificado por su
huella SHA-256. No cambia nada mas.
