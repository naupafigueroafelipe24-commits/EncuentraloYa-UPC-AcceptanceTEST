# language: es
@EP07 @US33 @funcional
Característica: US33 - Alertar objetos próximos a caducar (25 días)
  Como gestor de objetos perdidos
  Quiero recibir una alerta automática a los 25 días de guardado un objeto sin reclamos
  Para avisar a tiempo antes de cumplir los 30 días de cierre o donación

  @US33-E1 @feliz
  Escenario: Marcar a los 25 días
    Dado que un objeto cumple 25 días en almacén sin reclamos
    Cuando se ejecuta la revisión diaria
    Entonces el sistema lo marca como “Próximo a caducar”
    Y avisa al gestor de la sede

  @US33-E2 @limite
  Esquema del escenario: Umbral de días
    Dado que un objeto lleva “<días>” días en almacén
    Cuando se ejecuta la revisión diaria
    Entonces el sistema “<resultado>”

    Ejemplos:
      | días | resultado                          |
      | 24   | no lo marca                        |
      | 25   | lo marca como Próximo a caducar    |
      | 30   | lo incluye como elegible para acta |

  @US33-E3 @alterno
  Escenario: Objeto con reclamo en revisión
    Dado que el objeto lleva 25 días pero tiene un reclamo “En revisión”
    Cuando se ejecuta la revisión diaria
    Entonces el sistema no lo marca
