# TEST CONTENEDOR / STAGING V5.20

Pruebas realizadas sobre copia del paquete, sin tocar VPS real:

- bash -n módulos principales: OK
- py_compile del app.py generado por web_remote_control: OK
- Runtime app.py vivo 1 segundo: OK
- Marcadores verificados:
  - WEB REMOTE CONTROL TOTAL PRO
  - Panel web By N3N3-IA-PRO
  - AUTO FIX WEBSOCKET
  - N3N3_WEBREMOTE_V520
  - N3N3_WSAUTOFIX_V520
- ZipFile.testzip OK.

Nota: no se ejecutó Certbot real porque requiere dominio apuntando a la VPS y puertos 80/443 públicos.
