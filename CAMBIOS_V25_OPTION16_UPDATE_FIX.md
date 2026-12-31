# V-2.5 - Fix opción 16 actualización GitHub

- La opción 16 ahora detecta también el archivo `versao` de la raíz del repo.
- El comparador acepta formatos `V-2.5`, `2.5`, `205` y `VERSION: V-2.5`.
- Se limpia mejor el cache viejo para que no siga mostrando versiones anteriores.
- El menú, verifatt y attscript usan la versión más alta entre `versao`, `VERSION`, `Modulos/versao`, `Install/versao` y `Sistema/versao`.
