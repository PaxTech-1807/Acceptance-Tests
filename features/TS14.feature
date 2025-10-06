Feature: TS14 Endpoints para trabajadores (GET /workers, GET /workers/{id}, POST /workers)
  Como developer,
  quiero implementar endpoints para trabajadores
  para gestionar el personal del sistema.

  Scenario: Registro de trabajador
    Given llega POST /workers con <datos válidos>
    When se validan y guardan
    Then retorna <201 Created> con el <id del trabajador>

  Examples:
    | datos válidos                 | 201 Created | id del trabajador |
    | nombre, servicios, disponibilidad | sí      | wkr-001          |

  Scenario: Listar trabajadores
    Given un <usuario> consulta GET /workers
    When hay <trabajadores> registrados
    Then retorna <200 OK> con la <lista de trabajadores>

  Examples:
    | usuario | trabajadores | 200 OK | lista de trabajadores |
    | admin   | sí           | sí     | sí                    |

  Scenario: Consultar por ID
    Given un <id> de trabajador válido
    When se accede a GET /workers/{id}
    Then retorna <200 OK> con la <ficha del trabajador>

  Examples:
    | id      | 200 OK | ficha del trabajador |
    | wkr-001 | sí     | sí                   |
