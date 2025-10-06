Feature: US16 Renovación automática de suscripción
  Como dueño/administrador,
  quiero que mi plan se renueve automáticamente
  para no tener que pagar manualmente cada vez.

  Scenario: Renovación automática sin errores
    Given el <administrador> tiene <renovación automática> activa en su <plan>
    And la <tarjeta> registrada es válida
    When llega la <fecha de renovación>
    Then el sistema renueva la <suscripción> y mantiene los <beneficios>

  Examples:
    | administrador | renovación automática | plan     | tarjeta | fecha de renovación | suscripción | beneficios                   |
    | Carla         | sí                    | Pro      | válida  | 30-nov-2025         | Activa      | Reportes Pro, Soporte prior. |
    | Martín        | sí                    | Business | válida  | 15-dic-2025         | Activa      | Multi-sede, Exportación      |

  Scenario: Confirmación de renovación exitosa
    Given la <suscripción> fue renovada automáticamente
    When se procesa el cargo de la <tarjeta>
    Then el sistema envía <confirmación> y <comprobante> al <correo>

  Examples:
    | suscripción | tarjeta | confirmación        | comprobante      | correo                  |
    | Activa      | válida  | Renovación exitosa  | RCPT-2025-0001   | admin@salon.com         |
    | Activa      | válida  | Renovación exitosa  | RCPT-2025-0002   | owner@barberia.com      |
