Feature: US17 Selección de salón
  Como cliente,
  quiero buscar y seleccionar un salón de belleza/barbería
  para elegir dónde agendar mi cita.

  Scenario: Búsqueda de salones disponibles
    Given el <cliente> desea agendar una cita
    And se encuentra en la vista de <búsqueda de salones>
    When ingresa un <término de búsqueda> y confirma
    Then el sistema muestra <salones disponibles> que coinciden con el término

  Examples:
    | cliente | búsqueda de salones | término de búsqueda | salones disponibles      |
    | Ana     | listado             | corte de cabello    | Beauty Bar, Glow & Go    |
    | Luis    | listado             | barbería            | Barber King, Estilo Único |

  Scenario: Selección exitosa del salón
    Given el <cliente> visualiza un <salón> en los resultados
    When selecciona el <salón> para continuar
    Then el sistema asocia el <salón> a la futura cita del cliente

  Examples:
    | cliente | salón            |
    | Ana     | Glow & Go Hair   |
    | Luis    | Barber King      |
