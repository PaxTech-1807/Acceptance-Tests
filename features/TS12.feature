Feature: TS12 Endpoints para gestión de proveedores (GET /providers, GET /providers/{id}, POST /providers)
  Como developer,
  quiero exponer los endpoints de proveedores
  para manejar el registro y consulta de proveedores.

  Scenario: Registro de proveedor
    Given llega POST /providers con <datos válidos>
    When se valida la solicitud
    Then se crea el <proveedor> y retorna <201 Created> con <id>

  Examples:
    | datos válidos            | proveedor | 201 Created | id   |
    | nombre, ruc, contacto    | creado    | sí          | pr1  |

  Scenario: Visualización de todos los proveedores
    Given un <usuario> consulta GET /providers
    When existen <proveedores> registrados
    Then retorna <200 OK> con la <lista de proveedores>

  Examples:
    | usuario | proveedores | 200 OK | lista de proveedores |
    | admin   | sí          | sí     | sí                   |

  Scenario: Consulta por ID
    Given existe un <proveedor> con <id>
    When se consulta GET /providers/{id}
    Then retorna <200 OK> con los <datos del proveedor>

  Examples:
    | proveedor | id  | 200 OK | datos del proveedor |
    | pr1       | pr1 | sí     | sí                  |
