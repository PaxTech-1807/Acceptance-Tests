Feature: US29 Visualización general de los servicios (Landing)
  Como visitante,
  quiero ver una vista general de los servicios ofrecidos
  para entender qué tipo de atención puedo recibir.

  Scenario: Mostrar catálogo de servicios
    Given el <visitante> ingresa a la <landing>
    When abre la sección <servicios>
    Then el sistema lista los <servicios activos> con <categoría> y <precio desde>

  Examples:
    | visitante | landing | servicios | servicios activos           | categoría     | precio desde |
    | Sofía     | home    | sección   | Corte, Color, Uñas, Barba   | Belleza/Barbería | S/ 30     |
    | Diego     | home    | sección   | Peinado, Tinte, Keratina    | Belleza         | S/ 25     |

  Scenario: Ver detalle básico de un servicio
    Given el <visitante> está en <servicios>
    When selecciona un <servicio>
    Then el sistema muestra <descripción breve>, <duración estándar> y <CTA registrarse>

  Examples:
    | visitante | servicios | servicio      | descripción breve         | duración estándar | CTA registrarse |
    | Sofía     | sección   | Corte Dama    | Corte y styling básico    | 50 min            | visible         |
    | Diego     | sección   | Barba Premium | Perfilado y toalla caliente| 40 min           | visible         |
