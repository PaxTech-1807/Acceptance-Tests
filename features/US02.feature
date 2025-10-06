Feature: US02 Registro de un salón de belleza/barbería
  Como dueño/administrador,
  quiero registrar mi negocio
  para gestionar mis servicios en la plataforma.

  Scenario: Registro exitoso de un negocio
    Given el <administrador> ingresa <razón social>, <RUC>, <email> y <teléfono> válidos
    When confirma el registro del <negocio>
    Then el sistema almacena los datos y muestra la <confirmación>

  Examples:
    | administrador | razón social     | RUC        | email                     | teléfono     | negocio   | confirmación        |
    | Carla         | PACTECH SALÓN    | 20123456789| contacto@pactechsalon.pe  | 999-111-222  | Registrado| Negocio registrado  |
    | Martín        | BARBER KING SAC  | 20567891234| admin@barberking.com      | 988-222-333  | Registrado| Negocio registrado  |

  Scenario: Registro fallido por datos inválidos
    Given el <administrador> ingresa <datos inválidos> del <negocio>
    When intenta registrarlo
    Then el sistema rechaza el registro y muestra el <mensaje de error>

  Examples:
    | administrador | datos inválidos       | negocio | mensaje de error                |
    | Carla         | RUC con formato inválido | Nuevo  | RUC inválido                    |
    | Martín        | email sin dominio     | Nuevo   | Correo electrónico no válido    |
