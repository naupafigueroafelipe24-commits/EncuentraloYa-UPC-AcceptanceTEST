# language: es
@EP02 @NF03 @no_funcional
Característica: NF03 - Usabilidad del registro en 3 pasos desde el celular
  Como personal de custodia
  Quiero registrar un hallazgo en un máximo de 3 pasos desde mi celular
  Para que el registro sea rápido durante mi turno

  @NF03-E1 @feliz
  Esquema del escenario: Registro en tres pasos
    Dado que custodia abre el registro desde su celular
    Cuando completa el paso “<paso>”
    Entonces el sistema solicita “<contenido>”

    Ejemplos:
      | paso | contenido                     |
      | 1    | foto del objeto               |
      | 2    | categoría y descripción breve |
      | 3    | sede y lugar del hallazgo     |

  @NF03-E2 @limite
  Escenario: Pantalla pequeña
    Dado que custodia usa un celular con pantalla de 360 px de ancho
    Entonces todos los controles son visibles sin desplazamiento horizontal

  @NF03-E3 @alterno
  Escenario: Retroceder conserva datos
    Dado que custodia está en el paso 3
    Cuando vuelve al paso 1
    Entonces los datos ingresados siguen cargados

  @NF03-E4 @limite
  Escenario: Tiempo de registro
    Dado que 3 custodios realizan la prueba de usabilidad
    Entonces cada registro se completa en 90 segundos o menos
