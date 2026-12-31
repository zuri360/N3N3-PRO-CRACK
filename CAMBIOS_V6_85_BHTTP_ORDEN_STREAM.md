# N3N3-IA-PRO v6.86

Corrige la desconexión SSH `Remote sent corrupt MAC` observada inmediatamente
después de activar tun2socks.

Las 32 conexiones download podían consumir la cola según el orden de llegada
de cada goroutine y asociar un bloque anterior a una secuencia superior. El
motor v1.5 ahora:

- sirve obligatoriamente las ventanas 0–7, 8–15… antes de 256+;
- conserva las respuestas por secuencia para reintentos idempotentes;
- avanza rápidamente las posiciones vacías del mismo stride de 256;
- nunca permite que una ventana alta adelante a una ventana baja;
- mantiene batch=8, 32 downloads y 16 uploads concurrentes.

La corrección de puertos y del probe BHP1 de v6.84 se conserva.

