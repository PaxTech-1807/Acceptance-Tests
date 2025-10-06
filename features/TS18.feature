Feature: TS18 Endpoints para gestión de usuarios (GET /users, GET /users/{id})
  Como developer,
  quiero implementar endpoints de lectura de usuarios
  para consultar la información general de usuarios registrados.

  Scenario: Ver todos los usuarios
    Given un <admin> accede a GET /users
    When hay <usuarios> registrados
    Then retorna <200 OK> con la <lista de usuarios>

  Examples:
    | admin | usuarios | 200 OK | lista de usuarios |
    | sí    | sí       | sí     | sí                |

  Scenario: Ver usuario por ID
    Given un <id de usuario> válido
    When se consulta GET /users/{id}
    Then retorna <200 OK> con los <datos del usuario>

  Examples:
    | id de usuario | 200 OK | datos del usuario |
    | usr-001       | sí     | sí                |
