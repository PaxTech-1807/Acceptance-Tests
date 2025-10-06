Feature: TS04 Diseño adaptable y accesible
  Como developer,
  quiero aplicar diseño adaptable y accesibilidad
  para que la app funcione bien en distintos dispositivos y sea usable por todos.

  Scenario: Visualización en diferentes dispositivos móviles
    Given el <usuario> accede desde <Android> o <iOS>
    When navega por <pantallas principales>
    Then los <componentes> se adaptan al <tamaño de pantalla> sin solapes

  Examples:
    | usuario | Android | iOS | pantallas principales | componentes | tamaño de pantalla |
    | ana     | sí      |     | home, agenda          | responsivos | 360x800            |
    | luis    |         | sí  | home, perfil          | responsivos | 375x812            |

  Scenario: Accesibilidad con lector de pantalla
    Given un <usuario con discapacidad visual> usa <TalkBack o VoiceOver>
    When recorre <botones, inputs y enlaces>
    Then todos tienen <etiquetas accesibles> y el foco es <predecible>

  Examples:
    | usuario con discapacidad visual | TalkBack o VoiceOver | botones, inputs y enlaces | etiquetas accesibles | foco  |
    | sí                              | TalkBack             | sí                        | sí                   | correcto |
