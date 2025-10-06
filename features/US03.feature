Feature: US03 Inicio de sesión del usuario
  Como usuario,
  quiero iniciar sesión con mi correo y contraseña
  para acceder a mi cuenta.

  Scenario: Inicio de sesión exitoso
    Given el <usuario> tiene una <cuenta> registrada
    And ingresa <email> y <contraseña> correctos
    When solicita iniciar sesión
    Then el sistema permite el acceso al <panel>

  Examples:
    | usuario | cuenta | email                 | contraseña | panel   |
    | Ana     | sí     | ana.perez@mail.com    | ****       | Cliente |
    | Luis    | sí     | l.gamarra@mail.com    | ****       | Cliente |

  Scenario: Fallo por credenciales incorrectas
    Given el <usuario> ingresa <email> o <contraseña> incorrectos
    When intenta iniciar sesión
    Then el sistema rechaza el acceso y muestra el <mensaje de error>

  Examples:
    | usuario | email                 | contraseña | mensaje de error                |
    | Ana     | ana.perez@mail.com    | ****?      | Credenciales inválidas          |
    | Luis    | l.gamarra@mail.com    |            | Correo o contraseña requeridos  |
