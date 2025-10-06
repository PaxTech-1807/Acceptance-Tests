Feature: US19 Visualización de citas agendadas
  Como cliente,
  quiero ver mis citas agendadas
  para saber cuándo y dónde tengo una reserva.

  Scenario: Consulta de citas futuras
    Given el <cliente> tiene citas registradas
    And accede a <Mis citas>
    When filtra por <próximas>
    Then el sistema muestra la lista de <citas futuras> con fecha y hora

  Examples:
    | cliente | próximas | citas futuras                    |
    | Ana     | sí       | 07-oct 10:00, 12-oct 09:30       |
    | Luis    | sí       | 08-oct 15:00                     |

  Scenario: Revisión de detalles de una cita
    Given el <cliente> selecciona una <cita>
    When abre el detalle
    Then el sistema muestra <fecha>, <hora> y <ubicación> del servicio

  Examples:
    | cliente | cita         | fecha      | hora       | ubicación                      |
    | Ana     | Corte simple | 07-oct-25  | 10:00 a. m.| Av. Primavera 123, Surco       |
    | Luis    | Barba        | 08-oct-25  | 3:00 p. m. | Jr. Central 456, Miraflores    |
