Feature: US26 Alertas por vencimiento o fallo de pago
  Como usuario,
  quiero ser alertado si hay un problema con mi pago o si está por vencer mi suscripción
  para tomar acciones a tiempo.

  Scenario: Alerta de vencimiento próximo
    Given la <suscripción> del <usuario> está por vencer
    And faltan <días para vencer> días
    When el sistema ejecuta la <verificación periódica>
    Then envía una <alerta de vencimiento> al <canal> configurado

  Examples:
    | usuario | suscripción | días para vencer | verificación periódica | alerta de vencimiento     | canal  |
    | Ana     | Pro         | 7                | job diario             | Tu plan vence en 7 días   | email  |
    | Luis    | Business    | 3                | job diario             | Tu plan vence en 3 días   | push   |

  Scenario: Notificación por fallo de pago
    Given se intentó cobrar la <renovación> del <usuario>
    When la pasarela retorna <estado de pago> = fallido
    Then el sistema envía <notificación de fallo> con <instrucciones>

  Examples:
    | usuario | renovación | estado de pago | notificación de fallo     | instrucciones                    |
    | Ana     | Pro        | fallido        | No pudimos procesar tu pago| Actualiza tu tarjeta en la app   |
    | Luis    | Business   | fallido        | Pago rechazado             | Reintenta con otro medio         |
