# N3N3-IA-PRO v6.97 — perfiles HCR compatibles

La opción BHTTP Custom conserva el mismo binario HCR y cambia solamente los
perfiles seleccionables del servicio:

- RAPIDO: transporte `plain`, frame `2000`, poll `4s`.
- EQUILIBRADO: transporte `plain`, frame `4000`, poll `5s`.
- ESTABLE: transporte `plain`, frame `6000`, poll `6s`.

Los tres mantienen los límites nativos comprobados del servidor: 2048
conexiones, 32 sesiones y 16 sesiones por IP. El servicio conserva
`Restart=always`, autoarranque, límite alto de archivos y recuperación sin
agotar reintentos.

Una VPS actualizada no cambia automáticamente su configuración HCR existente.
Sus valores quedan como PERSONALIZADO hasta que el administrador elige uno de
los perfiles nuevos. Al aplicar un perfil se guardan también transporte y poll;
si el servicio falla, se restauran todos los valores anteriores.

No se modificaron N3BHTTP, Proxy Claro, UDP Gateway, SSH, usuarios, TOKEN/HWID,
licencias, firewall ni puertos existentes.
