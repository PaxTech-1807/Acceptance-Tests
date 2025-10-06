Feature: US24 Gestión de cuentas bancarias
  Como dueño/administrador,
  quiero registrar, modificar o eliminar cuentas bancarias
  para administrar correctamente los pagos recibidos.

  Scenario: Registrar una cuenta bancaria válida
    Given el <administrador> desea registrar una <cuenta bancaria>
    And ingresa <titular>, <banco> y <número de cuenta> válidos
    When guarda la <cuenta bancaria>
    Then el sistema almacena la <cuenta bancaria> exitosamente

  Examples:
    | administrador | cuenta bancaria | titular        | banco   | número de cuenta |
    | Carla         | Cuenta 1        | PACTECH S.A.C. | BCP     | 123-45678901     |
    | Martín        | Cuenta 2        | PACTECH S.A.C. | Interbank | 223-98765432   |

  Scenario: Modificar una cuenta existente
    Given existe una <cuenta bancaria> registrada
    When el <administrador> actualiza el <número de cuenta> o <titular>
    Then el sistema guarda los cambios y confirma la actualización

  Examples:
    | administrador | cuenta bancaria | número de cuenta | titular         |
    | Carla         | Cuenta 1        | 123-45678902     | PACTECH S.A.C. |
    | Martín        | Cuenta 2        | 223-98765433     | PACTECH S.A.C. |
