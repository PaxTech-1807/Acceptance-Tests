Feature: US22 Administración de servicios ofrecidos
  Como dueño/administrador,
  quiero agregar, editar o eliminar servicios
  para mantener mi catálogo actualizado.

  Scenario: Registrar un nuevo servicio
    Given el <administrador> desea añadir un <servicio> al catálogo
    And completa <nombre>, <duración> y <precio> válidos
    When guarda el nuevo servicio
    Then el sistema registra el <servicio> y lo muestra en la lista

  Examples:
    | administrador | servicio          | nombre          | duración | precio  |
    | Carla         | Corte simple      | Corte simple    | 50 min   | S/ 40   |
    | Martín        | Trat. keratina    | Keratina        | 90 min   | S/ 150  |

  Scenario: Eliminar un servicio existente
    Given el <administrador> visualiza el <servicio> en el catálogo
    When solicita eliminar el <servicio>
    Then el sistema retira el <servicio> y confirma la eliminación

  Examples:
    | administrador | servicio       |
    | Carla         | Peinado evento |
    | Martín        | Tinte básico   |
