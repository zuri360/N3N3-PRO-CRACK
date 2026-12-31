# V-5.14 - UPDATE IMPACT / POPUP FIX

- Corrige verificador embebido viejo en el menú que seguía buscando V-5.00.
- El verificador real ahora busca V-5.14 y normaliza /bin/versao, /etc/SSHPlus/version, /etc/SSHPlus/version_info y /home/sshplus.
- El instalador instala primero el n3n3_update_impact_check nuevo antes de verificar impacto.
- Se limpia cache de versión (/tmp/att y /tmp/sshplus_remote_version_cache) para que no siga apareciendo popup después de actualizar.
- AtScript pasa la versión esperada y normaliza versión al finalizar.
- No se tocaron usuarios, bots, backups, HWID/TOKEN, CheckUser, tráfico, Banner/MiniBanner, redirección, puertos, UFW ni iptables.
