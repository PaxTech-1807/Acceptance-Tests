Feature: TS13 Endpoints para perfil de proveedores (GET /providerProfile/{id}, POST /providerProfile)
  Como developer,
  quiero gestionar los perfiles de proveedores
  para almacenar y consultar su información pública.

  Scenario: Registro de perfil
    Given llega POST /providerProfile con <datos de perfil válidos>
    When el backend valida y persiste
    Then crea el <perfil de proveedor> y retorna <201 Created>

  Examples:
    | datos de perfil válidos      | perfil de proveedor | 201 Created |
    | descripción, redes, horarios | creado              | sí          |

  Scenario: Visualización de perfil por ID
    Given un <id de proveedor> válido
    When se consulta GET /providerProfile/{id}
    Then responde <200 OK> con el <perfil de proveedor>

  Examples:
    | id de proveedor | 200 OK | perfil de proveedor |
    | pr1             | sí     | sí                  |
