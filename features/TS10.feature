Feature: TS10 Crear endpoints para suscripciones (GET/POST/PUT /suscripciones)
  Como developer,
  quiero implementar GET /suscripciones, POST /suscripciones y PUT /suscripciones
  para gestionar los planes de los usuarios.

  Scenario: Consultar planes disponibles
    Given un <usuario> accede a GET /suscripciones
    When el backend procesa la solicitud
    Then devuelve <200 OK> con <lista de planes y beneficios>

  Examples:
    | usuario | 200 OK | lista de planes y beneficios |
    | ana     | sí     | sí                            |

  Scenario: Cambio de plan
    Given un <usuario> con <plan activo> quiere cambiar de plan
    When envía PUT /suscripciones con el <nuevo plan>
    Then el backend actualiza la <suscripción> y retorna <200 OK>

  Examples:
    | usuario | plan activo | nuevo plan | 200 OK |
    | ana     | Pro         | Business   | sí     |
