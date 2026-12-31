# N3N3-IA-PRO v6.86

- Corrige el autoimpacto de Protocolo Claro: una actualización ya no deja el ejecutable instalado en v1.4.0.
- Detecta arquitectura amd64, arm64, arm y 386.
- Obtiene el binario v1.5.0 desde el paquete local o el Manager, valida SHA256 y versión antes de instalar.
- Reemplaza `/usr/local/bin/n3n3-claro-proxy` de forma atómica y reinicia los servicios configurados.
- Si Protocolo Claro no está instalado, no modifica ni instala el componente.
- No cambia el motor BHTTP v1.5.0 ni las funciones de usuarios, licencias, cuotas, bots o backups.
