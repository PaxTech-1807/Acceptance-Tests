Feature: TS06 Crear endpoint de login con JWT (POST /login)
  Como developer,
  quiero crear el endpoint POST /login con generación de JWT
  para autenticar a los usuarios del sistema.

  Scenario: Login exitoso
    Given un <usuario> envía <correo> y <contraseña> correctos a POST /login
    When el backend verifica credenciales
    Then responde con <200 OK> y un <JWT válido> con <expiración>

  Examples:
    | usuario      | correo            | contraseña | 200 OK | JWT válido | expiración |
    | ana@mail.com | ana@mail.com      | ****       | sí     | sí        | 60 min     |

  Scenario: Login fallido
    Given un <usuario> envía credenciales inválidas
    When el backend verifica
    Then responde con <401 Unauthorized> y <mensaje de error>

  Examples:
    | usuario      | mensaje de error        |
    | ana@mail.com | Credenciales inválidas  |
