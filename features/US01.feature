Feature: US01 Registro de un cliente
  Como cliente,
  quiero registrarme proporcionando mis datos personales
  para crear una cuenta.

  Scenario: Registro exitoso de un cliente
    Given el <cliente> ingresa <nombres>, <apellidos>, <email> y <contraseña> válidos
    When confirma el registro
    Then el sistema crea la <cuenta> y muestra la <confirmación>

  Examples:
    | cliente | nombres | apellidos | email                 | contraseña | cuenta | confirmación        |
    | Ana     | Ana     | Pérez     | ana.perez@mail.com    | ****       | Creada | Registro exitoso    |
    | Luis    | Luis    | Gamarra   | l.gamarra@mail.com    | ****       | Creada | Registro exitoso    |

  Scenario: Registro fallido por datos incompletos
    Given el <cliente> no completa todos los <datos requeridos>
    When intenta registrarse
    Then el sistema rechaza el registro y muestra el <mensaje de error>

  Examples:
    | cliente | datos requeridos             | mensaje de error                      |
    | Ana     | falta email                  | Correo electrónico es obligatorio     |
    | Luis    | falta contraseña             | Contraseña es obligatoria             |
