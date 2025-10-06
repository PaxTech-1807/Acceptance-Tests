Feature: US14 Contratación de plan de suscripción
  Como dueño/administrador,
  quiero contratar un plan
  para activar sus beneficios en mi cuenta.

  Scenario: Activación exitosa de un plan
    Given el <administrador> elige un <plan>
    And acepta los <términos> y el <método de pago>
    When confirma la contratación
    Then el sistema activa la <suscripción> y muestra <confirmación>

  Examples:
    | administrador | plan     | términos | método de pago | suscripción | confirmación          |
    | Carla         | Pro      | sí       | Tarjeta        | Activa      | Plan Pro activado     |
    | Martín        | Business | sí       | Tarjeta        | Activa      | Plan Business activado|

  Scenario: Habilitar beneficios tras contratar
    Given el <administrador> contrató el <plan>
    When la activación se completa
    Then el sistema habilita los <beneficios> del <plan> en la cuenta

  Examples:
    | administrador | plan     | beneficios                          |
    | Carla         | Pro      | Reportes Pro, Soporte priorizado    |
    | Martín        | Business | Multi-sede, Exportaciones avanzadas |
