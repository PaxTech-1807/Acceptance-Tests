Feature: US07 Cierre de sesión
  Como usuario,
  quiero poder cerrar sesión de forma segura
  para proteger mis datos cuando no uso la app.

  Scenario: Cierre de sesión exitoso
    Given el <usuario> mantiene una <sesión activa>
    And está en la vista de <ajustes de cuenta>
    When pulsa el <botón> "Cerrar sesión"
    Then el sistema finaliza la <sesión> y redirige a <pantalla de inicio>

  Examples:
    | usuario | sesión activa | ajustes de cuenta | botón         | sesión | pantalla de inicio |
    | Ana     | sí            | perfil            | Cerrar sesión | cerrada| Login              |
    | Luis    | sí            | perfil            | Cerrar sesión | cerrada| Login              |

  Scenario: Intento de cerrar sesión sin sesión activa
    Given no existe una <sesión activa>
    When el <usuario> intenta cerrar sesión
    Then el sistema no realiza cambios y muestra el <mensaje>

  Examples:
    | usuario | sesión activa | mensaje                           |
    | Ana     | no            | No hay una sesión iniciada        |
    | Luis    | no            | No hay una sesión iniciada        |
