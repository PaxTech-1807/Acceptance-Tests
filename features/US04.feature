Feature: US04 Recuperación de contraseña
  Como usuario,
  quiero recuperar el acceso a mi cuenta si olvido la contraseña
  para poder usar la plataforma nuevamente.

  Scenario: Solicitud exitosa de recuperación
    Given el <usuario> ingresa su <email> registrado
    When solicita recuperar la contraseña
    Then el sistema envía <instrucciones> al <email> y muestra <confirmación>

  Examples:
    | usuario | email                 | instrucciones           | confirmación                 |
    | Ana     | ana.perez@mail.com    | Enlace de restablecimiento | Solicitud registrada       |
    | Luis    | l.gamarra@mail.com    | Código de verificación  | Solicitud registrada        |

  Scenario: Solicitud fallida por información no registrada
    Given el <usuario> ingresa un <email> no registrado
    When solicita recuperar la contraseña
    Then el sistema informa que no puede completar la <solicitud> y sugiere <crear cuenta>

  Examples:
    | usuario | email                  | solicitud | crear cuenta           |
    | Ana     | ana@dominio-invalido   | No       | Mostrar enlace a registro |
    | Luis    | luis@otrodominio.com   | No       | Mostrar enlace a registro |
