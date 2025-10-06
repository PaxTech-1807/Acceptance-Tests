Feature: US10 Configuración de los horarios
  Como dueño/administrador,
  quiero configurar los horarios de atención de mis trabajadores
  para definir sus días y horas disponibles.

  Scenario: Configuración exitosa de horarios
    Given el <administrador> ingresa <intervalos> válidos para un <trabajador>
    When guarda la configuración de <horarios>
    Then el sistema registra los <horarios> y quedan disponibles para reservas

  Examples:
    | administrador | trabajador | intervalos                 | horarios          |
    | Carla         | Pedro      | Lun-Vie 9:00–13:00, 15–19  | Guardados         |
    | Martín        | Ana        | Sáb 9:00–13:00             | Guardados         |

  Scenario: Conflicto por solapamiento de horarios
    Given el <administrador> ingresa <intervalos> que se superponen
    When intenta guardar los <horarios>
    Then el sistema impide el registro y muestra el <error> de solapamiento

  Examples:
    | administrador | intervalos                     | error                         |
    | Carla         | Lun 9:00–12:00 y Lun 11:00–13:00 | Horarios se superponen        |
    | Martín        | Vie 10:00–14:00 y Vie 13:00–15:00 | Horarios se superponen        |
