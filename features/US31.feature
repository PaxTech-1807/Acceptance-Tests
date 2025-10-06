Feature: US31 Planes y precios (Landing)
  Como visitante,
  quiero ver los planes de suscripción y sus precios
  para saber si se ajustan a mis necesidades.

  Scenario: Mostrar planes y precios
    Given el <visitante> ingresa a la sección <planes y precios>
    When la página carga correctamente
    Then el sistema lista los <planes> con <precios> y <características> principales

  Examples:
    | visitante | planes y precios | planes              | precios              | características          |
    | Sofía     | sección          | Basic, Pro, Business| S/0, S/99, S/199     | Reservas, Reportes, Multi-sede |
    | Diego     | sección          | Basic, Pro          | S/0, S/99            | Reservas, Reportes       |

  Scenario: Ver detalle de un plan específico
    Given el <visitante> ve la lista de <planes>
    When selecciona el <plan> para más información
    Then el sistema muestra el <detalle del plan> y el <CTA registrarse>

  Examples:
    | visitante | planes | plan     | detalle del plan             | CTA registrarse |
    | Sofía     | lista  | Pro      | Reportes Pro, Soporte prior. | visible         |
    | Diego     | lista  | Business | Multi-sede, Exportaciones    | visible         |
