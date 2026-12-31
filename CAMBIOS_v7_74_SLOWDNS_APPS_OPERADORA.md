# N3N3 Core v7.74 — SlowDNS para apps por el DNS de la operadora

Problema: con Movistar (y otras operadoras que interceptan el puerto 53) las
apps del panel no conectaban por el SlowDNS para apps, aunque HTTP Custom sí.
Los DNS de la operadora minimizan los nombres: primero preguntan solo por el NS
(`A? ns2.dominio`) y el servidor DNSTT clásico contestaba NXDOMAIN ("no existe").
Con esa respuesta el DNS de la operadora descartaba todo lo que cuelga del NS y
nunca mandaba los datos del túnel.

Cambio:
- El servidor DNSTT de apps (n3n3-dnstt-apps, dnstt v1.20241021.0 + parche
  `n3n3-dnstt-apps-v774.patch`) responde NOERROR sin dato a los nombres sin
  datos del túnel (nombre pelado, nombres parciales, A/NS/otros tipos) y solo
  completa con datos las consultas TXT reales.
- Las instalaciones existentes reciben el binario nuevo solas (verificado por
  sha256 8edc6b912eeb…) al entrar al menú SlowDNS, con `--vigia`, o una vez por
  arranque desde el menú principal. Solo se reinicia el SlowDNS de apps.
- El SlowDNS de HTTP Custom no cambia.
