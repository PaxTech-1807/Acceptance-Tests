Feature: TS16 Endpoints para gestión de reviews (GET /reviews, GET /reviews/{id}, POST /reviews)
  Como developer,
  quiero implementar endpoints para reviews
  para gestionar las reseñas de los clientes.

  Scenario: Listar todas las reviews
    Given un <usuario> accede a GET /reviews
    When hay <reseñas> registradas
    Then retorna <200 OK> con la <lista de reseñas>

  Examples:
    | usuario | reseñas | 200 OK | lista de reseñas |
    | admin   | sí      | sí     | sí               |

  Scenario: Registrar nueva review
    Given llega POST /reviews con <contenido válido>
    When se valida y guarda
    Then retorna <201 Created> con el <id de la review>

  Examples:
    | contenido válido            | 201 Created | id de la review |
    | calificación, comentario    | sí          | rvw-001         |

  Scenario: Consultar review por ID
    Given un <id de review> válido
    When se accede a GET /reviews/{id}
    Then retorna <200 OK> con la <review encontrada>

  Examples:
    | id de review | 200 OK | review encontrada |
    | rvw-001      | sí     | sí                |
