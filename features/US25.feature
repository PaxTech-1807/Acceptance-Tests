Feature: US25 Recepción de notificaciones del estado de la cita
  Como cliente,
  quiero recibir notificaciones sobre confirmación, cancelación o modificación de citas
  para estar al tanto de mis reservas.

  Scenario: Notificación por confirmación de cita
    Given el <cliente> agenda una <cita>
    When la <cita> cambia a estado <confirmada>
    Then el sistema envía una <notificación> de confirmación al <dispositivo>

  Examples:
    | cliente | cita           | confirmada | notificación      | dispositivo |
    | Ana     | Corte simple   | sí         | Cita confirmada   | móvil       |
    | Luis    | Barba          | sí         | Cita confirmada   | móvil       |

  Scenario: Notificación por modificación o cancelación
    Given existe una <cita> previamente agendada
    When la <cita> es <modificada> o <cancelada>
    Then el sistema envía una <notificación> con el <detalle del cambio>

  Examples:
    | cita           | modificada | cancelada | notificación             | detalle del cambio             |
    | Corte simple   | sí         | no        | Cita reprogramada        | Nuevo horario: 12:00 p. m.     |
    | Barba          | no         | sí        | Cita cancelada           | Cancelada por el negocio       |
