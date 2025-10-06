Feature: TS07 Crear endpoint para agendar citas (POST /citas)
  Como developer,
  quiero crear el endpoint POST /citas
  para que los usuarios puedan agendar una cita con un salón.

  Scenario: Cita agendada correctamente
    Given un <cliente> envía fecha y hora <disponibles> a POST /citas
    When la solicitud es <válida>
    Then el backend crea la <cita> y devuelve <201 Created> con <detalle>

  Examples:
    | cliente | disponibles | válida | cita   | 201 Created | detalle       |
    | ana     | sí          | sí     | creada | sí          | id, fecha, hora |

  Scenario: Horario no disponible
    Given un <cliente> intenta agendar en un <horario ocupado>
    When envía la solicitud
    Then el sistema responde <409 Conflict> indicando <indisponibilidad>

  Examples:
    | cliente | horario ocupado | 409 Conflict | indisponibilidad |
    | ana     | 07-oct 10:00    | sí           | sí               |
