# Core v7.84 - SlowDNS: la ayuda arriba y el valor en su propia linea

Al instalar o cambiar datos, la pregunta, el ejemplo y el valor iban en el mismo renglon. Con un NS
largo, lo que se pegaba se iba fuera de la pantalla. Ahora cada pregunta se muestra asi:

    NS de apps (el que va en la app)
    Enter deja: nsapp.tudominio.com
    > (aca se escribe o se pega)

Vale para las once preguntas del modulo: SlowDNS de HTTP Custom ([01] y [03]) y SlowDNS para apps
([09] -> [01] y [03]). No cambian el orden, lo que se guarda, el motor ni los servicios.
