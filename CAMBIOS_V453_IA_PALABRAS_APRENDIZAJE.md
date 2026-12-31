# V-4.53 IA palabras simples y aprendizaje

- IA entiende palabras simples: usuario nuevo, alta, nuevo, eliminar, baja, sacar, renovar, backup, puertos, ram, conectados, correo, etc.
- Si la orden es ambigua, pregunta tipo de usuario: SSH común, GB, TOKEN o HWID.
- Para eliminar/baja pregunta tipo: SSH/GB, TOKEN, HWID o vencidos.
- Agrega base de aprendizaje local en /etc/N3N3/ia_learning.db.
- Cuando la IA entiende una frase, la guarda para reconocerla más rápido la próxima vez.
- Nuevo menú en Configuración IA: [08] BASE PALABRAS IA para ver o borrar palabras aprendidas.
- Solo se tocó ModulosIA/n3n3_ia_assistant y capturador de palabras en Modulos/menu.
