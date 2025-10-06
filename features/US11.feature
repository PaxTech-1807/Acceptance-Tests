Feature: US11 Visualización de beneficios de suscripción
  Como dueño/administrador,
  quiero ver qué beneficios incluye cada plan
  para elegir el más adecuado para mí.

  Scenario: Consulta de beneficios por plan
    Given el <administrador> tiene una <cuenta activa>
    And navega a la sección de <beneficios de suscripción>
    When selecciona un <plan>
    Then el sistema muestra los <beneficios> asociados al <plan>

  Examples:
    | administrador | cuenta activa | beneficios de suscripción | plan   | beneficios                         |
    | Carla         | sí            | página                    | Basic  | Reservas estándar                   |
    | Martín        | sí            | página                    | Pro    | Reservas avanzadas, Reportes Pro    |

  Scenario: Ver solo beneficios del plan seleccionado
    Given el <administrador> está en la vista de <beneficios de suscripción>
    When filtra por el <plan>
    Then el sistema muestra únicamente los <beneficios> del <plan> elegido

  Examples:
    | administrador | beneficios de suscripción | plan   | beneficios                      |
    | Carla         | página                    | Pro    | Reportes Pro, Soporte priorizado|
    | Martín        | página                    | Basic  | Reservas estándar               |
