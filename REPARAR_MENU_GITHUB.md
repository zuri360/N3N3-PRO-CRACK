# Reparación de `menu: command not found`

El problema era que el instalador estaba descargando archivos desde la rama `main` aunque se ejecutaba desde `main`.

Archivos corregidos:

- `N3N3-PRO`
- `script/64/Plus`
- `script/arm64/Plus`
- `Install/list`

Después de subir este ZIP a GitHub en la rama `main`, reinstalá en la VPS:

```bash
rm -f N3N3-PRO
wget -O N3N3-PRO https://raw.githubusercontent.com/eze1087/EL-N3N3-IA-PRO-CODE/refs/heads/main/N3N3-PRO
chmod 777 N3N3-PRO
GITHUB_REPO=EL-N3N3-IA-PRO-CODE GITHUB_BRANCH=main bash ./N3N3-PRO
hash -r
menu
```

Verificación rápida:

```bash
ls -l /bin/menu /usr/local/bin/menu /usr/bin/menu 2>/dev/null
```
