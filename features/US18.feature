Feature: US18 Creación de citas
  Como cliente,
  quiero agendar una cita según disponibilidad
  para recibir el servicio deseado.

  Scenario: Registro correcto de cita nueva
    Given el <cliente> eligió un <servicio> en un <salón>
    And define un <horario> válido
    When confirma la reserva
    Then la cita se registra correctamente y se muestra la <confirmación>

  Examples:
    | cliente | servicio        | salón           | horario         | confirmación          |
    | Ana     | Corte simple    | Glow & Go Hair  | 10:00 a. m.     | Reserva confirmada    |
    | Luis    | Afeitado clásico| Barber King     | 3:30 p. m.      | Reserva confirmada    |

  Scenario: Verificación de disponibilidad antes de agendar
    Given el <cliente> selecciona un <horario> para un <servicio> en un <salón>
    When el sistema valida la disponibilidad del <horario>
    Then la cita se agenda solo si el <horario> está libre

  Examples:
    | cliente | servicio       | salón          | horario     |
    | Ana     | Keratina       | Glow & Go Hair | 11:30 a. m. |
    | Luis    | Corte + Barba  | Barber King    | 5:00 p. m.  |
