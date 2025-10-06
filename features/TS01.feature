Feature: TS01 Encriptación de contraseñas
  Como developer,
  quiero asegurar las contraseñas mediante hashing y salting
  para proteger los datos de los usuarios.

  Scenario: Almacenamiento seguro al registrarse
    Given un <nuevo usuario> se registra con una <contraseña en texto plano>
    When el backend procesa el alta de usuario
    Then almacena la <contraseña> en formato <hash con salt> y no guarda texto plano

  Examples:
    | nuevo usuario | contraseña en texto plano | contraseña | hash con salt |
    | ana@mail.com  | S3gura!2025              | confidencial| sí            |

  Scenario: Comparación segura al hacer login
    Given un <usuario> registrado intenta iniciar sesión
    And existe un <hash con salt> persistido para su cuenta
    When el backend compara la <contraseña ingresada> con el <hash con salt>
    Then valida la coincidencia sin exponer la contraseña en texto plano

  Examples:
    | usuario       | contraseña ingresada | hash con salt |
    | ana@mail.com  | S3gura!2025          | sí            |
