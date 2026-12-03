# language: es
@EP05 @US27 @funcional
Característica: US27 - Asignar sede a una cuenta de custodia
  Como administrador del sistema UPC
  Quiero asignar o cambiar la sede de una cuenta de custodia
  Para que cada agente gestione solo los objetos de su sede

  @US27-E1 @feliz
  Esquema del escenario: Cambiar de sede
    Dado que un agente pertenece a “Monterrico”
    Cuando el administrador lo asigna a “<sede>”
    Entonces los permisos de la nueva sede se aplican de inmediato

    Ejemplos:
      | sede       |
      | San Isidro |
      | San Miguel |
      | Villa      |

  @US27-E2 @error
  Escenario: Sin sede
    Dado que el administrador edita una cuenta
    Cuando deja la sede vacía y guarda
    Entonces el sistema muestra “Selecciona una sede”

  @US27-E3 @alterno
  Escenario: Pendientes en la sede anterior
    Dado que el agente tiene reclamos pendientes en su sede actual
    Cuando el administrador cambia su sede
    Entonces el sistema muestra una advertencia antes de confirmar
