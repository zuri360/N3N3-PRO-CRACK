# N3N3-IA-PRO v7.12 + Manager v3.56

Entrega del 10/09/2026. Continúa sobre v7.11 y Manager v3.55, con la restauración Rufus que el usuario confirmó funcionando.

## Pantalla de actualización

- Un solo recuadro compacto desde la preparación hasta la verificación final, con el logo dentro del marco.
- Detecta el ancho de la terminal por `/dev/tty`, incluso cuando las respuestas entran por una tubería y la salida pasa por `tee` para guardar el registro.
- Ancho máximo de 64 columnas; se reduce cuando la terminal es más angosta y deja una columna libre para evitar saltos automáticos de línea.
- El logo de píxeles aparece cuando entra completo. En terminales pequeñas se mantiene el nombre y los textos ajustados al ancho.
- Se elimina del recorrido de actualización la animación grande que se dibujaba fuera del recuadro.
- El instalador, los pasos intermedios y la finalización comparten el mismo dibujo en x64 y ARM64.
- El progreso del instalador ocupa la etapa 45–75 % de la actualización; la verificación posterior continúa desde 80 %. La confirmación final se muestra después de comprobar el resultado.
- Los fallos y las actualizaciones parciales conservan su diagnóstico y su código de salida.

Se incluye `VISTA_ACTUALIZACION_v7_12.png`, renderizado de referencia a partir de la salida real de las funciones de dibujo. El color y la tipografía dependen del cliente SSH.

## Error de .bashrc que aparece en la captura

El limpiador anterior de AUTO MENU podía terminar de borrar un bloque en el primer `fi`, aunque existieran condicionales anidados. Además, había caminos alternativos que borraban líneas individuales y podían dejar fragmentos `else/fi`.

Ahora:

- Retira bloques N3N3 identificados completos y puede reparar restos reconocibles del hook antiguo.
- Conserva alias, variables y comandos ajenos al autoarranque.
- Prepara el resultado en un archivo temporal, ejecuta `bash -n`, guarda un respaldo y reemplaza el archivo de forma atómica.
- Si encuentra un error que no puede atribuir al hook N3N3, conserva el original y avisa; no elimina `else` o `fi` de forma indiscriminada.
- El nuevo archivo de `profile.d` también se valida antes de reemplazarlo.
- El actualizador ejecuta el reparador después del autoimpacto, con el módulo más reciente. Si queda una revisión pendiente, aparece un aviso al terminar y el detalle se guarda en `/var/log/n3n3-ia-pro/profile_repair.log`.

No se recibió el `.bashrc` real de esa VPS: la reparación se comprobó con archivos temporales que reproducen los bloques afectados y los restos del limpiador anterior. Un error distinto requerirá revisar su caso concreto.

## Actualizar

1. Subir el contenido del ZIP de Manager al repositorio/paquete correspondiente y actualizar el Manager a **v3.56**, por el procedimiento habitual (`bash update_manager.sh` desde el paquete cuando corresponda).
2. Subir el contenido del ZIP del script a su repositorio y actualizar N3N3 en la VPS a **v7.12**.
3. Cerrar esa sesión SSH y volver a entrar. Una sesión abierta puede conservar código del menú/autoarranque anterior.
4. Comprobar que el inicio se vea ordenado y que la versión instalada sea v7.12.

Actualizar el Manager prepara la distribución; cada VPS debe actualizarse para recibir los nuevos módulos. Cada ZIP contiene una carpeta principal: se sube su contenido a la raíz del repositorio, respetando `Modulos/`, `Install/`, `script/` y las demás rutas.

Si se desea comprobar la sintaxis del perfil después de actualizar:

```bash
bash -n /root/.bashrc
```

Sin salida y con código 0 significa que la sintaxis es válida. La pantalla final avisa si el reparador dejó una revisión pendiente.

## Verificación

- 15 pruebas de dibujo y perfiles temporales: ancho real bajo PTY/tuberías, columnas desactualizadas en el entorno, siete anchos entre 28 y 120, igualdad de las pantallas, progreso, avisos, bloques anidados, restos `else/fi`, ajustes ajenos, respaldos, repetición y enlaces simbólicos.
- 16 pruebas del flujo de actualización y sus conexiones con el refresco de WhatsApp: errores del instalador, actualización parcial, éxito verificado y conservación de la identidad de los bots.
- El adaptador de esas pruebas se amplió para las nuevas funciones de presentación; las condiciones de éxito y error siguen siendo las mismas.
- Sintaxis de los archivos modificados y validador de release del proyecto.
- Comparación del script con la carpeta `bundle/` y los dos ZIP internos del Manager; integridad de los ZIP finales.

La reparación Rufus y las funciones de usuarios, bots y protocolos se conservan. Claro permanece en v1.18 y WhatsApp en v4.51. No se ejecutó una actualización real de la VPS desde este entorno.
