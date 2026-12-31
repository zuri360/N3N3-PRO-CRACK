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

## Repositorio

- Web: https://github.com/zuri360/N3N3-PRO-CRACK
- Raw: https://raw.githubusercontent.com/zuri360/N3N3-PRO-CRACK/main

## Uso

```bash
wget -O N3N3-PRO https://raw.githubusercontent.com/zuri360/N3N3-PRO-CRACK/main/N3N3-PRO
chmod +x N3N3-PRO
bash ./N3N3-PRO
```

> El repositorio está privado: el link raw requiere autenticación o que el repo sea público.
> También se puede seguir usando el manager con `N3N3_MANAGER_URL="http://manager-n3n3-ia-pro.elnene.site:8088"`.

No subir credenciales ni tokens a este repositorio.
