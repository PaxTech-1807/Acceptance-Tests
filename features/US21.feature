Feature: US21 Historial de modificaciones de citas
  Como cliente,
  quiero ver los cambios realizados a mis citas
  para tener un seguimiento completo de mis actividades.

  Scenario: Registrar cambios de una cita
    Given el <cliente> edita una <cita>
    When el sistema confirma el cambio
    Then se registra una <entrada de historial> con fecha y hora

  Examples:
    | cliente | cita          | entrada de historial         |
    | Ana     | Corte simple  | 06-oct-25 14:05 Cambio de hora|
    | Luis    | Barba         | 05-oct-25 16:20 Cambio de día |

  Scenario: Consultar historial de una cita
    Given existen <entradas> previas en el historial de una <cita>
    When el <cliente> abre el historial
    Then el sistema muestra las <entradas> ordenadas por fecha

  Examples:
    | cliente | cita          | entradas                             |
    | Ana     | Corte simple  | [06-oct 14:05, 04-oct 10:12]         |
    | Luis    | Barba         | [05-oct 16:20]                       |
