Feature: US27 Configuración de medios de notificación
  Como usuario,
  quiero elegir si recibir notificaciones por correo, SMS o dentro de la plataforma
  para tener un mejor control de mi información.

  Scenario: Seleccionar medio de notificación preferido
    Given el <usuario> accede a <preferencias de notificación>
    When selecciona <medio preferido>
    Then el sistema guarda el <medio preferido> como predeterminado

  Examples:
    | usuario | preferencias de notificación | medio preferido |
    | Ana     | pantalla                     | email           |
    | Luis    | pantalla                     | push            |

  Scenario: Confirmación de medio seleccionado
    Given el <usuario> cambia el <medio preferido>
    When guarda los <cambios>
    Then el sistema confirma la <actualización> y aplica el <medio preferido>

  Examples:
    | usuario | medio preferido | cambios  | actualización |
    | Ana     | SMS             | guardados| aplicada      |
    | Luis    | email           | guardados| aplicada      |
