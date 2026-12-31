# N3N3-IA-PRO v6.80 — DTProto oficial multi-arquitectura

Cambio puntual sobre v6.79:
- Se incorporan los cuatro binarios oficiales DTProto Server v3.2.0 suministrados por el administrador: amd64, arm64, ARM 32-bit y 386.
- El instalador detecta automáticamente `uname -m` y elige el binario correspondiente.
- Cada arquitectura tiene SHA256 oficial fijo e independiente; un binario alterado es rechazado.
- Se mantiene el menú DTProto en español y el actualizador local N3N3, sin descargar instalador/menú/binario desde el repositorio DTunnel.
- La validación oficial del token DTProto no se modifica ni se omite.
- El token del administrador no se guarda en el código ni en los paquetes.

No se modifica la lógica de KEY-CODE N3N3, usuarios, tráfico, Mini Banner, BadVPN, backups, bots, CheckUser ni el backend del Manager.
