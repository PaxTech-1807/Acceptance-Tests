Feature: TS11 Crear endpoint para recibir notificaciones (POST /notificaciones)
  Como developer,
  quiero crear el endpoint POST /notificaciones
  para recibir y registrar eventos que generen alertas al usuario.

  Scenario: Notificación por cita creada
    Given un <evento> de <cita creada> se genera en el sistema
    When se envía a POST /notificaciones con <payload válido>
    Then el backend registra la <notificación> y dispara el <canal> configurado

  Examples:
    | evento       | cita creada | payload válido | notificación | canal   |
    | booking      | sí          | sí             | registrada   | push    |
    | booking      | sí          | sí             | registrada   | email   |

  Scenario: Notificación por vencimiento de pago
    Given una <suscripción> está por <vencer>
    When el job programado envía POST /notificaciones
    Then el sistema registra la <notificación> y la envía al <usuario>

  Examples:
    | suscripción | vencer | notificación     | usuario        |
    | Pro         | 7 días | Alerta de venc.  | ana@mail.com   |
