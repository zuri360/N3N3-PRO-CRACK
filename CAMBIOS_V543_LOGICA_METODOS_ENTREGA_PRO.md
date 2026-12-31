# V-5.44 - Lógica PRO de métodos de entrega

- Separado el menú PAYLOAD/HOST/ARCHIVO/APP por método real.
- Host + Payload mantiene backend, ID, dominios, payload y guía payload.
- Custom Archivo solo muestra Host Custom, Custom Archivo e Instructivo Cliente.
- App Personalizada solo muestra App Personalizada e Instructivo Cliente.
- Eliminado selector de método dentro del bot de método, porque cada bot ya tiene método fijo.
- Corregida escritura de textos editables para evitar que lleguen al cliente como `$'texto'` o con símbolos raros.
- Aplicado en Telegram y WhatsApp, raíz/Modulos/Install/Sistema.
