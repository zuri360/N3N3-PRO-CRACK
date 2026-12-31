# V-5.16 - CONEXAO VIEJO NEUTRALIZADO

- Neutraliza el menú viejo CONEXAO duplicado/portugués.
- /bin/conexao ahora es un wrapper seguro que abre /bin/modo_conexion.
- El menú viejo se conserva como respaldo interno:
  /bin/conexao_legacy
  /etc/SSHPlus/legacy/conexao_legacy.bak
- Si algún módulo viejo necesita funciones, puede cargarlas desde legacy sin abrir el menú viejo.
- MODO DE CONEXION sigue usando el menú N3N3 y no cae al duplicado.
- No se tocaron usuarios, bots, backups, HWID/TOKEN, CheckUser, tráfico, Mini Banner, redirección, puertos, UFW ni iptables.
