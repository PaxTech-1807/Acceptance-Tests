Feature: US34 Contacto o soporte (Landing)
  Como visitante,
  quiero poder contactarme con el equipo o recibir soporte
  para resolver dudas antes de registrarme.

  Scenario: Acceso a los canales de contacto
    Given el <visitante> abre la sección <contacto/soporte>
    When elige un <canal>
    Then el sistema muestra las <instrucciones> y habilita el <envío de mensaje>

  Examples:
    | visitante | contacto/soporte | canal   | instrucciones                | envío de mensaje |
    | Sofía     | sección          | formulario | Complete los campos requeridos | habilitado       |
    | Diego     | sección          | email    | Envíe su consulta a soporte    | habilitado       |

  Scenario: Confirmación de recepción de mensaje
    Given el <visitante> envía una <consulta>
    When el sistema la recibe
    Then muestra una <confirmación> y asigna un <ticket>

  Examples:
    | visitante | consulta             | confirmación          | ticket     |
    | Sofía     | Dudas sobre planes   | Mensaje recibido      | TCK-1001   |
    | Diego     | Integración de pagos | Mensaje recibido      | TCK-1002   |
