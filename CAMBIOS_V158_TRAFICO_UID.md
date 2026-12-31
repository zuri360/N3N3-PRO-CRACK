# V-1.58 N3N3-1A-PR0-CODE

- Corrección puntual del módulo [12] TRÁFICO POR USUARIO.
- Se reemplaza el método basado solo en conexiones instantáneas por medición real por UID usando iptables owner.
- Ya no reparte el consumo igual entre usuarios.
- El tráfico no atribuible queda como SISTEMA para cerrar con RED global.
- Agrega diagnóstico y reparación de reglas de medición.
