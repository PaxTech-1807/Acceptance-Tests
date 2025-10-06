Feature: US13 Estado y nivel de suscripción
  Como dueño/administrador,
  quiero ver el estado de mi suscripción actual
  para saber si está activa y cuándo expira.

  Scenario: Ver estado y nivel de la suscripción
    Given el <administrador> tiene una <suscripción>
    When abre la sección de <mi suscripción>
    Then el sistema muestra el <estado> y el <nivel> actuales

  Examples:
    | administrador | suscripción | mi suscripción | estado | nivel   |
    | Carla         | sí         | panel          | Activa | Pro     |
    | Martín        | sí         | panel          | Activa | Basic   |

  Scenario: Ver fecha de expiración
    Given la <suscripción> del <administrador> está activa
    When consulta la <fecha de expiración>
    Then el sistema muestra la <fecha de expiración> con día y hora

  Examples:
    | administrador | suscripción | fecha de expiración |
    | Carla         | sí          | 30-nov-2025 23:59   |
    | Martín        | sí          | 15-dic-2025 23:59   |
