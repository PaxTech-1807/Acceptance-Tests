Feature: US28 Recepción de notificaciones sobre promociones y descuentos
  Como cliente,
  quiero recibir promociones y descuentos que me interesen
  para aprovechar ofertas relevantes.

  Scenario: Envío de promoción activa a público objetivo
    Given existe una <promoción> vigente
    And el <cliente> optó por recibir <promociones>
    When el sistema segmenta por <intereses>
    Then envía la <promoción> al <canal> configurado

  Examples:
    | cliente | promoción        | promociones | intereses     | canal |
    | Ana     | -20% en manicure | sí          | Uñas/Manicure | push  |
    | Luis    | 2x1 en barba     | sí          | Barbería      | email |

  Scenario: Recepción correcta de la promoción
    Given el <cliente> tiene <canal> válido
    When se lanza la <promoción>
    Then el cliente recibe la <notificación de promo> y puede <abrir detalle>

  Examples:
    | cliente | canal | promoción        | notificación de promo | abrir detalle |
    | Ana     | push  | -20% en manicure | Promo recibida        | sí            |
    | Luis    | email | 2x1 en barba     | Promo recibida        | sí            |
