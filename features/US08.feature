Feature: US08 Eliminación de cuenta
  Como usuario,
  quiero eliminar mi cuenta y datos personales
  para dejar de utilizar la plataforma si así lo deseo.

  Scenario: Eliminación exitosa de cuenta
    Given el <usuario> está <autenticado>
    And confirma la <eliminación> en el <diálogo de seguridad>
    When introduce su <contraseña> y acepta
    Then el sistema elimina la <cuenta> y envía <confirmación por correo>

  Examples:
    | usuario | autenticado | diálogo de seguridad | contraseña | cuenta  | confirmación por correo     |
    | Ana     | sí          | visible              | ****       | eliminada| Enlace de confirmación enviado |
    | Luis    | sí          | visible              | ****       | eliminada| Enlace de confirmación enviado |

  Scenario: Fallo por falta de autenticación
    Given el <usuario> no está <autenticado>
    When intenta eliminar su <cuenta>
    Then el sistema bloquea la acción y muestra el <mensaje de error>

  Examples:
    | usuario | autenticado | cuenta | mensaje de error                     |
    | Ana     | no          | propia | Debe iniciar sesión para continuar   |
    | Luis    | no          | propia | Debe iniciar sesión para continuar   |
