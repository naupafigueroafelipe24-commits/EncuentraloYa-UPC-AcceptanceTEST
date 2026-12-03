# language: es
@EP07 @US34 @funcional
Característica: US34 - Generar acta digital de cierre
  Como gestor de objetos perdidos
  Quiero generar un acta digital de cierre para objetos con más de 30 días almacenados
  Para formalizar su donación o baja administrativa al terminar el ciclo

  @US34-E1 @feliz
  Escenario: Generar acta
    Dado que existen objetos con más de 30 días en almacén
    Cuando el gestor los selecciona y presiona “Generar Acta”
    Entonces el sistema crea un PDF con la lista de objetos, fecha y responsable
    Y cambia su estado a “Cerrado”

  @US34-E2 @alterno
  Esquema del escenario: Tipo de acta
    Dado que el gestor genera un acta
    Cuando elige el tipo “<tipo>”
    Entonces el PDF indica “<destino>”

    Ejemplos:
      | tipo                | destino             |
      | Donación            | Donación            |
      | Baja administrativa | Baja administrativa |

  @US34-E3 @alterno
  Escenario: Sin objetos elegibles
    Dado que ningún objeto supera los 30 días
    Cuando el gestor abre “Generar Acta”
    Entonces el botón está deshabilitado con el mensaje “No hay objetos elegibles”

  @US34-E4 @error
  Escenario: Objeto con reclamo activo
    Dado que un objeto con más de 30 días tiene un reclamo “En revisión”
    Cuando el gestor intenta incluirlo
    Entonces el sistema lo excluye y muestra el motivo
