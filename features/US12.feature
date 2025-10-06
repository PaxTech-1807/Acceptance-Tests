Feature: US12 Visualización de precios
  Como dueño/administrador,
  quiero ver los precios de cada plan
  para tomar decisiones según mi presupuesto.

  Scenario: Ver precios de todos los planes
    Given el <administrador> accede a la sección de <planes y precios>
    When la vista carga correctamente
    Then el sistema muestra los <precios> y <características> de cada plan

  Examples:
    | administrador | planes y precios | precios               | características                |
    | Carla         | página           | S/0, S/99, S/199      | Basic, Pro, Business           |
    | Martín        | página           | S/0, S/99, S/199      | Basic, Pro, Business           |

  Scenario: Consultar precio de un plan específico
    Given el <administrador> visualiza <planes y precios>
    When selecciona el <plan>
    Then el sistema muestra el <precio> y detalle del <plan> elegido

  Examples:
    | administrador | planes y precios | plan     | precio |
    | Carla         | página           | Pro      | S/99   |
    | Martín        | página           | Business | S/199  |
