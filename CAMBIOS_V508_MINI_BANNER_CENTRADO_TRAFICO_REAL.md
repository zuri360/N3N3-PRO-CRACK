# V-5.08 - MINI BANNER CENTRADO / TRAFICO REAL

- Ajuste solo del mini banner POPUP PRO.
- Se mejora el centrado usando padding HTML seguro, porque HTTP Custom ignora <center> en el LOG.
- Se elimina la IP de la VPS del mini banner.
- Ahora muestra solo: Límite: X, tomando el límite de conexiones permitido del usuario.
- Consumo intenta tomar datos de las bases locales del tráfico real por usuario:
  /etc/SSHPlus/trafico_usuarios.db
  /etc/SSHPlus/trafico_real_usuarios.db
  /etc/SSHPlus/trafico_real.db
  /etc/N3N3/trafico_usuarios.db
  /etc/N3N3/trafico_real_usuarios.db
  /var/lib/n3n3/trafico_usuarios.db
  /var/lib/n3n3/trafico_real_usuarios.db
  /root/trafico_usuarios.db
  /root/trafico_real_usuarios.db
- Para usuarios por gigas, muestra cuota restante, total y porcentaje usado cuando detecta cuota local.
- No se tocaron PAM, puertos, UFW, iptables, usuarios, bots, backups, HWID/TOKEN, CheckUser, redirección ni el resto del código.
