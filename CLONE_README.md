# N3N3-PRO-CRACK (clon organizado)

Copia organizada del árbol servido por el manager de N3N3-PRO (v7.84).

## Contenido

- `N3N3-PRO`: bootstrap principal (verifica Ed25519/SHA-256 e instala/ejecuta `n3n3-core`).
- `SECURITY_RELEASE.json`: manifiesto firmado de la release.
- `IA_N3N3/core/bin/`: binarios del core por arquitectura (386, amd64, arm, arm64).
- `IA_N3N3/claro/`: componentes Claro (proxy, UDPGW, HCR y menu).
- `Modulos/`, `Install/`, `payload/`, `files/`, `script/`, `Sistema/`: módulos y lanzadores del runtime.
- `*.md`, `*.txt`, `*.json`: documentación, auditorías y pruebas de versiones.

## Estado de la copia

- Archivos descargados y verificados por SHA-256: 802.
- Archivos del manifiesto no disponibles en el manager (HTTP 404/502 upstream): 70.
- Se conserva la estructura de rutas original para que los lanzadores y el runtime encuentren cada archivo.

## Uso

```bash
chmod +x N3N3-PRO
N3N3_MANAGER_URL="http://manager-n3n3-ia-pro.elnene.site:8088" bash ./N3N3-PRO
```

No subir credenciales ni tokens a este repositorio.
