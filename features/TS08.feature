Feature: TS08 Crear endpoints para gestionar horarios (GET/PUT /horarios)
  Como developer,
  quiero crear GET /horarios y PUT /horarios
  para visualizar y actualizar los horarios del salón.

  Scenario: Visualización de horarios
    Given un <admin> consulta GET /horarios
    When existen <horarios configurados>
    Then el backend devuelve la <lista de horarios> con <códigos 200 OK>

  Examples:
    | admin  | horarios configurados | lista de horarios | códigos 200 OK |
    | carla  | sí                    | sí                | sí            |

  Scenario: Actualización de horarios
    Given un <admin> envía PUT /horarios con <nuevos intervalos>
    When la validación es <correcta>
    Then el backend actualiza y devuelve <200 OK> con <resultado>

  Examples:
    | admin | nuevos intervalos        | correcta | 200 OK | resultado     |
    | carla | Lun 9-13, 15-19          | sí       | sí     | actualizado   |
