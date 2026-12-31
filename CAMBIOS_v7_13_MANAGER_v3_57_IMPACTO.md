# N3N3-IA-PRO v7.13 / Manager v3.57

Esta versión continúa sobre v7.12 y conserva la restauración Rufus SSH/HWID
que ya se probó en la VPS.

## Cambios

- La verificación de impacto usa el mismo ancho compacto del instalador.
  Consulta la terminal real incluso cuando la entrada y la salida pasan por
  tuberías. Los textos largos continúan en la línea siguiente dentro del borde.
- El verificador independiente y las copias incluidas en el menú y el actualizador
  contienen exactamente el mismo código y la misma lista de mejoras.
- El informe automático reúne 50 comprobaciones: módulos, mejoras conservadas,
  runtimes de bots y Claro, inicio de sesión y versión instalada.
  Los componentes opcionales sin instancia se indican como SIN INSTALAR.
- Un fallo queda como PENDIENTE con su componente y código de salida; se siguen
  comprobando las demás filas. El resultado se guarda por ejecución y también
  como último informe. No se declara éxito si el instalador o el impacto fallan.
- El cierre del nuevo actualizador deja el informe completo visible hasta ENTER.
  Se puede deslizar hacia arriba para recorrerlo y consultarlo después desde el menú.
- Consultar el impacto ya no escribe una versión nueva ni regenera el banner.
- Las actualizaciones dirigidas por el nuevo actualizador hacen una sola
  verificación final. El diálogo automático de reseller no interrumpe el dibujo.
- Los tres módulos de WhatsApp se validan contra las mismas huellas que exige
  su reparador v4.51. Una copia incompleta con la marca correcta se rechaza;
  se sigue buscando otra ruta válida. La sincronización del verificador publica
  los módulos por reemplazo atómico e informa los errores al escribir.
- El reparador de inicio de sesión puede recuperar daños del limpiador anterior
  cuando un respaldo válido reproduce exactamente el archivo dañado al simular
  esa limpieza. Conserva cambios posteriores, valida la sintaxis antes de escribir
  y respalda el archivo actual. No elimina un `else` ajeno a ciegas.

## Cómo actualizar y consultar el informe

1. Subir el contenido completo del ZIP del script a su repositorio habitual.
2. Actualizar el Manager con el ZIP v3.57 completo y ejecutar `bash update_manager.sh`
   desde la carpeta extraída en el servidor Manager.
3. Actualizar el script desde su menú habitual, conservando la base de usuarios.
4. Cerrar y volver a abrir la sesión SSH para cargar los módulos nuevos.
5. Consultar **[22] UPDATE / MANAGER / BOTS → [04] VERIFICAR IMPACTO → [03] ULTIMO RESULTADO**.
   La opción [01] hace una comprobación nueva de los archivos instalados.

Una actualización iniciada desde v7.12 sigue ejecutando el actualizador que esa
sesión ya tenía cargado. Puede conservar su pantalla de cierre anterior durante
esa primera transición. El verificador v7.13 guarda igualmente el informe; el
nuevo menú permite verlo después de reconectar. Las siguientes actualizaciones
usan el nuevo cierre automáticamente.

Consulta directa del último informe:

```bash
bash /bin/n3n3_update_impact_check --report
```

El informe identifica su archivo de log exacto. Si un inicio de sesión conserva
un error sin respaldo verificable, figura como PENDIENTE. Las capturas recibidas
no contienen el log ni el contenido de ese perfil, por lo que no permiten
confirmar todas las causas de los errores de cada VPS. Si el error reaparece
después de reconectar, el log indicado permite continuar con evidencia.

## Validación

- 43 pruebas aisladas: 15 de dibujo/inicio de sesión, 16 de actualización y
  WhatsApp, y 12 del informe completo, integridad y recuperación verificable.
- Terminales de 28, 40, 54, 60, 70 y 120 columnas, con entrada por `printf`,
  salida por `tee` y un ancho heredado incorrecto de 160 columnas.
- Casos de componentes ausentes, fallos intermedios, informe incompleto,
  caché WhatsApp incorrecto, error del instalador y recuperación del perfil.
- Sintaxis Bash, integridad de los ZIP y validación de release del Manager.
- Los dos ZIP internos y `bundle/` contienen el mismo script completo.

Las pruebas usan archivos y servicios simulados. No se ejecutó una instalación
en una VPS real ni se modificaron cuentas del sistema de trabajo.

WhatsApp v4.51, el canal firmado Claro v1.18 y los módulos de usuarios se
conservan; esta versión cambia la actualización, su informe y la recuperación
del inicio de sesión.
