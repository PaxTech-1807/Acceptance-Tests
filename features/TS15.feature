Feature: TS15 Endpoints para clientes (GET /clients, GET /clients/{id}, POST /clients)
  Como developer,
  quiero crear endpoints para clientes
  para gestionar a los clientes del sistema.

  Scenario: Registro de cliente
    Given llega POST /clients con <datos de cliente válidos>
    When la validación es correcta
    Then se crea el <cliente> y retorna <201 Created> con <id>

  Examples:
    | datos de cliente válidos           | cliente | 201 Created | id     |
    | nombre, email, teléfono (válidos)  | creado  | sí          | cl-001 |

  Scenario: Listado de clientes
    Given un <admin> consulta GET /clients
    When existen <clientes> registrados
    Then retorna <200 OK> con la <lista de clientes>

  Examples:
    | admin | clientes | 200 OK | lista de clientes |
    | sí    | sí       | sí     | sí                |

  Scenario: Consulta individual
    Given un <id de cliente> válido
    When se accede a GET /clients/{id}
    Then retorna <200 OK> con los <datos del cliente>

  Examples:
    | id de cliente | 200 OK | datos del cliente |
    | cl-001        | sí     | sí                |
