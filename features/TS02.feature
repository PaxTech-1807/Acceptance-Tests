Feature: TS02 Actualización en tiempo real de horarios y citas
  Como developer,
  quiero que horarios y citas se actualicen en tiempo real
  para que los usuarios vean disponibilidad actualizada.

  Scenario: Horario actualizado sin recargar
    Given un <admin> actualiza el <horario> del salón
    And un <cliente> visualiza la pantalla de <disponibilidad>
    When se confirma el cambio de <horario>
    Then el <cliente> ve los <slots> actualizados sin recargar

  Examples:
    | admin   | horario     | cliente | disponibilidad | slots         |
    | carla   | Lun 9-13,15-19 | ana  | agenda        | 9:30, 10:00   |

  Scenario: Cita nueva visible en tiempo real
    Given un <cliente> crea una <cita confirmada>
    And el <salón> tiene abierto el <panel de agenda>
    When el backend registra la <cita confirmada>
    Then el <panel de agenda> refleja la <ocupación> al instante

  Examples:
    | cliente | cita confirmada | salón   | panel de agenda | ocupación |
    | ana     | 07-oct 10:00    | GlowGo  | semana          | bloqueado |
