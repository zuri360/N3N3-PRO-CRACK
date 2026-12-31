# TEST CONTENEDOR / STAGING V5.19

Pruebas realizadas sobre copia del paquete, sin tocar VPS real:

- bash -n módulos principales: OK
- py_compile del app.py generado por web_remote_control: OK
- Smoke runtime app.py 1s: OK
- Verificación de marcadores:
  - WEB REMOTE CONTROL PRO
  - AUTO FIX WEBSOCKET
  - QUE PUEDE HACER LA IA
- ZipFile.testzip OK al generar el paquete.

Nota: no se ejecutó certbot real porque requiere dominio apuntando a la VPS y puertos 80/443 públicos.
