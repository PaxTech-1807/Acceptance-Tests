Feature: TS03 Validaciones de formularios en app móvil y backend
  Como developer,
  quiero implementar validaciones robustas en formularios
  para evitar datos erróneos o maliciosos.

  Scenario: Campo requerido vacío
    Given el <usuario> deja vacío el campo <correo electrónico>
    When intenta enviar el <formulario>
    Then el sistema muestra un <mensaje de error> indicando que es requerido

  Examples:
    | usuario | correo electrónico | formulario | mensaje de error             |
    | ana     |                    | registro   | Correo electrónico requerido |

  Scenario: Formato incorrecto en campo de teléfono
    Given el <usuario> ingresa un <teléfono> con formato inválido
    When intenta enviar el <formulario>
    Then el sistema muestra un <mensaje de validación> y bloquea el envío

  Examples:
    | usuario | teléfono  | formulario | mensaje de validación     |
    | ana     | 9A8B7C6   | perfil     | Teléfono inválido         |
