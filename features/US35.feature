Feature: US35 Información sobre uTime (Landing)
  Como visitante,
  quiero acceder a una sección que explique quiénes son los creadores
  para tener confianza en la plataforma y su propósito.

  Scenario: Mostrar información sobre la startup
    Given el <visitante> está en la <landing>
    When hace clic en <About Us>
    Then el sistema muestra <misión>, <visión> y <propósito> de la empresa

  Examples:
    | visitante | landing | About Us | misión                 | visión                 | propósito                 |
    | Sofía     | home    | enlace   | Conectar clientes      | Ser plataforma líder   | Digitalizar servicios     |
    | Diego     | home    | enlace   | Facilitar reservas     | Impulsar negocios      | Mejorar experiencia       |

  Scenario: Visualizar integrantes del equipo
    Given el <visitante> se encuentra en <About Us>
    When navega la sección <equipo>
    Then puede ver <integrantes> con <rol> y <perfil>

  Examples:
    | visitante | About Us | equipo | integrantes              | rol                 | perfil      |
    | Sofía     | página   | sección| Ana P., Luis G., Carla R.| CEO, CTO, Product   | visibles    |
    | Diego     | página   | sección| Martín V., Karla S.      | Eng, Design         | visibles    |
