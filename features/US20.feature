Feature: US20 Modificación y cancelación de citas
  Como cliente,
  quiero modificar o cancelar citas con anticipación
  para reorganizar mis tiempos.

  Scenario: Modificar una cita antes de la fecha
    Given el <cliente> necesita cambiar su <cita>
    And selecciona un <nuevo horario> disponible
    When confirma la modificación
    Then el sistema actualiza la <cita> y muestra la <confirmación de cambio>

  Examples:
    | cliente | cita          | nuevo horario | confirmación de cambio |
    | Ana     | Corte simple  | 12:00 p. m.   | Cambio aplicado        |
    | Luis    | Barba         | 4:30 p. m.    | Cambio aplicado        |

  Scenario: Cancelar una cita con anticipación
    Given el <cliente> desea cancelar su <cita>
    When confirma la cancelación dentro de la <política permitida>
    Then el sistema elimina la <cita> y envía <confirmación de cancelación>

  Examples:
    | cliente | cita          | política permitida | confirmación de cancelación |
    | Ana     | Keratina      | 24h antes          | Cancelación confirmada      |
    | Luis    | Corte + Barba | 12h antes          | Cancelación confirmada      |
