Feature: TS09 Crear endpoint de pagos (POST /pagos)
  Como developer,
  quiero crear el endpoint POST /pagos
  para procesar pagos usando la pasarela integrada.

  Scenario: Pago procesado exitosamente
    Given el <usuario> envía <datos de pago válidos> a POST /pagos
    When la pasarela confirma el <estado=aprobado>
    Then el backend registra la <transacción> y retorna <201 Created> con <recibo>

  Examples:
    | usuario | datos de pago válidos | estado=aprobado | transacción | 201 Created | recibo  |
    | ana     | tarjeta válida        | sí              | registrada  | sí          | RCPT-1  |

  Scenario: Pago rechazado
    Given el <usuario> envía un <método de pago inválido>
    When se procesa la solicitud
    Then el sistema devuelve <402/400> con <motivo del fallo>

  Examples:
    | usuario | método de pago inválido | 402/400 | motivo del fallo    |
    | ana     | tarjeta expirada        | sí      | Tarjeta rechazada   |
