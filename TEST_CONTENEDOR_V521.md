# TEST CONTENEDOR / STAGING V5.21

Pruebas realizadas sobre copia del paquete, sin tocar VPS real:

- bash -n módulos principales: OK
- py_compile app.py WebRemote: OK
- Prueba local con curl del login: OK
- Control Total con botones separados: OK
- Menú N3N3 en Web con acciones correctas: OK
- Salida web limpia sin ANSI: implementado
- Fallback Install/list:
  - N3N3_WEBREMOTE_V521 OK
  - N3N3_WSAUTOFIX_V521 OK
- ZipFile.testzip OK.

Nota: no se ejecutó Certbot real porque requiere dominio apuntando a la VPS y puertos 80/443 públicos.
