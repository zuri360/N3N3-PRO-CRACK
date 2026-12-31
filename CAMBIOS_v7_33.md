# N3N3 v7.33 · [05] LISTA GENERAL: enumerada + orden alfabético

Base exacta: N3N3 v7.32 / Manager v3.83. Entrega: N3N3 v7.33 / Manager v3.84.

## Cambio

Al entrar a **[05] LISTA GENERAL** del menú principal aparece un submenú:

- **[01] LISTA ENUMERADA**: la lista general de v7.32, sin cambios (`infousers`).
- **[02] ORDEN ALFABETICO**: nueva tabla estilo "LISTA GENERAL DE USUARIOS SSH":

  `USUARIO │ CONTRASEÑA │ LIM. │ VALIDEZ │ BLOQ │ DESB`

  - Orden alfabético natural (sin distinguir mayúsculas; `esteban2` antes que `esteban15`).
  - Marca del revendedor a la derecha del título (`By ...`).
  - BLOQ/DESB: ● marca el estado actual (rojo = bloqueada, verde = habilitada).
  - Validez en días (`25 dias`), `VENCE HOY`, `VENCIDO`, `ILIMITADO`; sin signos de pregunta.
  - LIM. `∞` = sin límite. Colores por fila iguales a la lista enumerada.
  - TOKEN/HWID aparecen con su alias y `(TOKEN)`/`(HWID)`; nunca se muestra su clave interna.
  - Resumen: total por tipo, vigentes, vencen hoy, vencidos, bloqueados.
  - Columnas al ancho justo del contenido; en celular se acorta el encabezado
    y la columna B; en terminales de menos de 40 columnas, una línea por usuario.

Al volver de cualquiera de las dos listas se regresa al submenú (con un solo ENTER).

## Archivos

- `Modulos/n3n3_user_list.py`: modo `--mode alfabetica` (marca `N3N3_ALPHA_LIST_V733`),
  usa exactamente los mismos datos de la lista general; solo lectura.
- `menu` / `Modulos/menu`: `lista_general_menu` y `lista_general_alfabetica`.
- Instalador: `menu` exige marca V733. Informe de impacto verifica V733.
- Versión v7.33 en todos los puntos canónicos; lista de instalación embebida regenerada.

## Validación

Suite completa: sin fallas nuevas respecto de v7.32. Nuevas pruebas `test_v733_alpha_list.py`
(orden, columnas como la captura del cliente, sin "?", claves TOKEN ocultas, bordes alineados
en 11 anchos con y sin color, modo CLI de solo lectura, submenú [05]).
