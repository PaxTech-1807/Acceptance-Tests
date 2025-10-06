Feature: TS17 Endpoints para servicios ofrecidos (GET /services, POST /services)
  Como developer,
  quiero exponer endpoints de servicios
  para registrar y consultar los servicios del salón.

  Scenario: Registro de nuevo servicio
    Given llega POST /services con <payload válido>
    When la validación es correcta
    Then se crea el <servicio> y retorna <201 Created>

  Examples:
    | payload válido                       | servicio | 201 Created |
    | nombre, duración, precio, categoría  | creado   | sí          |

  Scenario: Visualizar servicios
    Given un <usuario> consulta GET /services
    When existen <servicios> activos
    Then retorna <200 OK> con la <lista de servicios>

  Examples:
    | usuario | servicios | 200 OK | lista de servicios |
    | cliente | sí        | sí     | sí                 |
