# V-4.75 — ChumoGH Plus Import + TOKEN

- Se mantiene la base de V-4.74 ChumoGH Plus Import.
- Se agrega detección y restauración de usuarios TOKEN de ChumoGH Plus.
- Formatos soportados ahora:
  - `HWID:HWID:HWID:DIAS:USUARIO`
  - `TOKEN:TOKEN:TOKEN:DIAS:USUARIO`
  - `USUARIO:CLAVE:LIMITE:DIAS:CLAVE`
- TOKEN se restaura como cuenta técnica Linux `usuario=TOKEN`, `clave=TOKEN`.
- TOKEN se registra en `/etc/SSHPlus/User-TOKEN`.
- SSH normal se mantiene compatible con `/root/usuarios.db` y `/etc/SSHPlus/senha`.
- HWID se mantiene compatible con `/etc/SSHPlus/User-HWID`.
- No se modifican otras funciones del script.
