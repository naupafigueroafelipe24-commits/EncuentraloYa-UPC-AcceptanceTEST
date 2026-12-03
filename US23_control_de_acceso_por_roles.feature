# language: es
@EP05 @US23 @funcional
Característica: US23 - Control de acceso por roles
  Como administrador del sistema UPC
  Quiero que cada rol acceda solo a las funciones que le corresponden
  Para evitar usos indebidos de la información

  @US23-E1 @seguridad
  Esquema del escenario: Permisos por rol
    Dado que un usuario tiene el rol “<rol>”
    Cuando intenta acceder a “<recurso>”
    Entonces el sistema responde “<resultado>”

    Ejemplos:
      | rol           | recurso                           | resultado |
      | Estudiante    | bandeja de reclamos               | denegado  |
      | Estudiante    | registro de hallazgos de custodia | denegado  |
      | Custodia      | registro de hallazgos             | permitido |
      | Custodia      | gestión de cuentas                | denegado  |
      | Gestor        | reportes de auditoría             | permitido |
      | Administrador | gestión de cuentas                | permitido |

  @US23-E2 @seguridad
  Escenario: Acceso directo por URL
    Dado que un estudiante conoce la URL de un módulo de custodia
    Cuando la abre directamente
    Entonces el sistema responde 403 y muestra “No tienes permiso”

  @US23-E3 @seguridad
  Escenario: Custodia limitada a su sede
    Dado que custodia pertenece a la sede “Villa”
    Cuando intenta editar un objeto de “Monterrico”
    Entonces el sistema lo impide

  @US23-E4 @alterno
  Escenario: Cambio de rol
    Dado que el administrador cambia el rol de un usuario
    Cuando el usuario inicia sesión nuevamente
    Entonces solo ve las funciones de su nuevo rol
