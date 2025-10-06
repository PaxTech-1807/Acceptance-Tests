Feature: US06 Personalización del perfil del salón de belleza/barbería
  Como dueño/administrador,
  quiero personalizar el perfil de mi salón con información relevante y estética
  para atraer a más clientes.

  Scenario: Personalización exitosa del perfil del negocio
    Given el <administrador> abre la <configuración del negocio>
    And actualiza <descripción>, <horarios>, <dirección> y <fotos>
    When guarda los <cambios>
    Then el sistema actualiza el <perfil público> y muestra <confirmación>

  Examples:
    | administrador | configuración del negocio | descripción        | horarios            | dirección                | fotos | perfil público | confirmación        |
    | Carla         | pantalla                  | Belleza integral   | Lun-Sab 9-19        | Av. Central 123, Lima    | sí    | actualizado    | Cambios guardados   |
    | Martín        | pantalla                  | Barbería clásica   | Mar-Dom 10-20       | Jr. Norte 456, Lima      | sí    | actualizado    | Cambios guardados   |

  Scenario: Fallo de personalización por datos inválidos
    Given el <administrador> edita la <configuración del negocio>
    When ingresa <datos inválidos> (p. ej., dirección vacía)
    Then el sistema rechaza los <cambios> y muestra el <mensaje de error>

  Examples:
    | administrador | configuración del negocio | datos inválidos | cambios | mensaje de error            |
    | Carla         | pantalla                  | dirección vacía | no      | Dirección requerida         |
    | Martín        | pantalla                  | horario inválido| no      | Formato de horario inválido |
