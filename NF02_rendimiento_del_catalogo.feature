# language: es
@EP01 @NF02 @no_funcional
Característica: NF02 - Rendimiento del catálogo
  Como estudiante de la UPC
  Quiero que el catálogo y sus filtros respondan en menos de 3 segundos
  Para ubicar mi objeto sin esperas

  @NF02-E1 @limite
  Esquema del escenario: Tiempo según volumen de datos
    Dado que el catálogo contiene “<objetos>” objetos
    Cuando el estudiante aplica “<filtros>”
    Entonces el sistema responde en menos de “<segundos>” segundos

    Ejemplos:
      | objetos | filtros                 | segundos |
      | 100     | sede                    | 3        |
      | 1000    | sede y categoría        | 3        |
      | 5000    | sede, categoría y fecha | 3        |

  @NF02-E2 @limite
  Escenario: Usuarios concurrentes
    Dado que 50 usuarios consultan el catálogo al mismo tiempo
    Entonces el 95 % de las respuestas tarda menos de 3 segundos

  @NF02-E3 @alterno
  Escenario: Red lenta
    Dado que el estudiante tiene una conexión lenta
    Cuando abre el catálogo
    Entonces el sistema muestra un indicador de carga en menos de 1 segundo
