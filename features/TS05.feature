Feature: TS05 Crear endpoint para registro de usuario (POST /usuarios)
  Como developer,
  quiero crear el endpoint POST /usuarios para registrar clientes y salones
  para permitir su incorporación al sistema.

  Scenario: Registro exitoso de cliente
    Given llega una solicitud POST /usuarios con <datos válidos de cliente>
    When el backend valida y persiste la información
    Then responde con <201 Created> y un <token de autenticación>

  Examples:
    | datos válidos de cliente          | 201 Created | token de autenticación |
    | nombre, email, contraseña (hash)  | sí          | sí                     |

  Scenario: Datos incompletos en el registro
    Given llega una solicitud POST /usuarios con <datos incompletos>
    When el backend valida la solicitud
    Then responde con <400 Bad Request> indicando <campos faltantes>

  Examples:
    | datos incompletos     | 400 Bad Request | campos faltantes      |
    | sin email o contraseña| sí              | email/contraseña      |
