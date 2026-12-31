# V-4.97 - POPUP DROPBEAR/PAM

- Popup Conexión PRO ahora usa la misma sesión SSH/Dropbear mediante PAM cuando está disponible.
- No abre puertos nuevos, no toca UFW/iptables y no descarga nada externo.
- Mantiene fallback por /etc/profile.d para clientes/sesiones que ejecutan perfil.
- Agrega opción [06] COMO FUNCIONA.
- Estado muestra hooks PAM en sshd/dropbear/login, profile, listeners y confirma que no abre puertos.
- Reseller/crédito del popup editable desde [04] EDITAR CREDITO y fallback al reseller general del script.
- No se tocaron usuarios, bots, backups, HWID/TOKEN, Manager, CheckUser ni redirección.
