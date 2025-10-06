Feature: US09 Visualización de los horarios
  Como dueño/administrador,
  quiero visualizar los horarios disponibles
  para saber cuándo mis trabajadores pueden aceptar citas.

  Scenario: Ver horarios disponibles configurados
    Given el <administrador> tiene <horarios> definidos
    When accede a la vista de <disponibilidad>
    Then el sistema muestra los <horarios disponibles> por trabajador

  Examples:
    | administrador | horarios | disponibilidad | horarios disponibles                 |
    | Carla         | sí       | calendario     | Lun-Vie 9:00–18:00, Sáb 9:00–13:00   |
    | Martín        | sí       | calendario     | Lun-Vie 10:00–19:00                  |

  Scenario: Ver estado vacío sin horarios definidos
    Given no existen <horarios> configurados
    When el <administrador> consulta la <disponibilidad>
    Then el sistema muestra el <mensaje> “No hay horarios registrados”

  Examples:
    | administrador | horarios | disponibilidad | mensaje                      |
    | Carla         | no       | calendario     | No hay horarios registrados  |
    | Martín        | no       | calendario     | No hay horarios registrados  |
