Feature: US23 Gestión de trabajadores
  Como dueño/administrador,
  quiero añadir o quitar trabajadores
  para organizar quién ofrece cada servicio.

  Scenario: Alta de un nuevo trabajador
    Given el <administrador> incorpora un <trabajador> con datos válidos
    And asigna <servicios> iniciales
    When guarda el registro del <trabajador>
    Then el sistema crea el perfil y lo deja disponible para agendar

  Examples:
    | administrador | trabajador | servicios                |
    | Carla         | Pedro     | Corte, Barba             |
    | Martín        | Ana       | Color, Trat. keratina    |

  Scenario: Baja de un trabajador inactivo
    Given el <administrador> identifica a un <trabajador> inactivo
    When confirma la eliminación del <trabajador>
    Then el sistema lo retira de la plantilla y de la asignación de servicios

  Examples:
    | administrador | trabajador |
    | Carla         | José       |
    | Martín        | Carla S.   |
