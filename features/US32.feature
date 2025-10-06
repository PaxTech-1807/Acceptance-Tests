Feature: US32 Testimonios (Landing)
  Como visitante,
  quiero leer testimonios de otros usuarios
  para ganar confianza en la plataforma.

  Scenario: Visualizar testimonios disponibles
    Given el <visitante> accede a la sección <testimonios>
    When la sección se renderiza
    Then el sistema muestra <comentarios> con <nombre del cliente> y <calificación>

  Examples:
    | visitante | testimonios | comentarios                 | nombre del cliente | calificación |
    | Sofía     | sección     | "Fácil de usar", "Rápido"   | Ana, Luis          | 4.8/5        |
    | Diego     | sección     | "Buen soporte"              | Karla              | 4.6/5        |

  Scenario: Navegar carrusel de testimonios
    Given el <visitante> está en <testimonios>
    When navega con <controles del carrusel>
    Then puede ver <más testimonios> sin recargar la página

  Examples:
    | visitante | testimonios | controles del carrusel | más testimonios |
    | Sofía     | sección     | flechas, indicadores   | sí              |
    | Diego     | sección     | flechas                | sí              |
