Feature: US30 Visualización de beneficios (Landing)
  Como visitante,
  quiero ver los beneficios de usar la plataforma
  para motivarme a registrarme.

  Scenario: Despliegue de beneficios generales
    Given el <visitante> accede a la sección <beneficios>
    When la página carga correctamente
    Then el sistema muestra <lista de beneficios> con <iconografía> y <resumen>

  Examples:
    | visitante | beneficios | lista de beneficios                    | iconografía | resumen            |
    | Sofía     | sección    | Reserva fácil, Recordatorios, Promos   | sí          | texto visible      |
    | Diego     | sección    | Pagos seguros, Calendario, Soporte     | sí          | texto visible      |

  Scenario: Validación de beneficios antes del registro
    Given el <visitante> no está <registrado>
    When revisa la <lista de beneficios>
    Then puede ver la <información completa> y el <CTA crear cuenta>

  Examples:
    | visitante | registrado | lista de beneficios | información completa | CTA crear cuenta |
    | Sofía     | no         | visible             | sí                   | visible          |
    | Diego     | no         | visible             | sí                   | visible          |
