Feature: US05 Edición del perfil del cliente
  Como cliente,
  quiero actualizar mi información personal
  para mantener mis datos actualizados.

  Scenario: Edición exitosa del perfil
    Given el <cliente> accede a <mi perfil>
    And modifica <nombre>, <teléfono> o <idioma> con datos válidos
    When guarda los <cambios>
    Then el sistema persiste los <cambios> y muestra <confirmación>

  Examples:
    | cliente | mi perfil | nombre        | teléfono    | idioma | cambios  | confirmación        |
    | Ana     | pantalla  | Ana P.        | 999-111-222 | ES     | guardados| Perfil actualizado  |
    | Luis    | pantalla  | Luis G.       | 988-222-333 | EN     | guardados| Perfil actualizado  |

  Scenario: Fallo por datos inválidos
    Given el <cliente> edita <mi perfil>
    When ingresa <datos inválidos> (p. ej., email sin formato)
    Then el sistema rechaza los <cambios> y muestra el <error de validación>

  Examples:
    | cliente | mi perfil | datos inválidos        | cambios | error de validación          |
    | Ana     | pantalla  | correo sin dominio     | no      | Correo electrónico inválido  |
    | Luis    | pantalla  | número muy corto       | no      | Teléfono inválido            |
