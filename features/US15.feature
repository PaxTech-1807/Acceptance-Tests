Feature: US15 Confirmación de pago
  Como usuario,
  quiero recibir una confirmación inmediata al completar un pago
  para asegurarme de que la transacción fue exitosa.

  Scenario: Confirmación inmediata tras pago válido
    Given el <usuario> realiza un <pago> con datos válidos
    When la pasarela confirma la transacción
    Then el sistema muestra <confirmación de pago> y envía <comprobante>

  Examples:
    | usuario | pago      | confirmación de pago | comprobante          |
    | Ana     | S/99 Pro  | Pago exitoso         | Recibo #PX-2025-1001 |
    | Luis    | S/199 Biz | Pago exitoso         | Recibo #PX-2025-1002 |

  Scenario: Consultar estado de un pago ya realizado
    Given el <usuario> completó un <pago>
    When consulta el <estado del pago> en su historial
    Then el sistema indica que el <pago> fue procesado correctamente

  Examples:
    | usuario | pago      | estado del pago |
    | Ana     | S/99 Pro  | Procesado       |
    | Luis    | S/199 Biz | Procesado       |
