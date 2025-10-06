Feature: US33 Call to action (Landing)
  Como visitante,
  quiero encontrar botones de acción claros
  para empezar a usar la plataforma fácilmente.

  Scenario: Visualización de CTAs principales
    Given el <visitante> navega la <landing>
    When se desplaza por <hero> y <secciones clave>
    Then el sistema muestra <CTAs> visibles y accesibles

  Examples:
    | visitante | landing | hero | secciones clave | CTAs                 |
    | Sofía     | home    | sí   | planes, beneficios | Registrarse, Probar demo |
    | Diego     | home    | sí   | servicios         | Registrarse, Contacto    |

  Scenario: Redirección al flujo tras hacer clic
    Given el <visitante> presiona un <CTA>
    When el sistema registra la acción
    Then redirige al <destino> correspondiente

  Examples:
    | visitante | CTA          | destino       |
    | Sofía     | Registrarse  | /signup       |
    | Diego     | Contacto     | /contact      |
