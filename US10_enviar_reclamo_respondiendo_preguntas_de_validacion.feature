# language: es
@EP03 @US10 @funcional
Característica: US10 - Enviar reclamo respondiendo preguntas de validación
  Como estudiante de la UPC
  Quiero responder las preguntas de validación sobre mi objeto perdido al enviar el reclamo
  Para demostrar de forma segura que soy el dueño legítimo

  @US10-E1 @feliz
  Escenario: Enviar reclamo
    Dado que el estudiante presiona “Reclamar” en un objeto “En custodia”
    Cuando responde todas las preguntas de validación y envía
    Entonces el sistema crea el reclamo con estado “En revisión”
    Y muestra la confirmación de envío

  @US10-E2 @error
  Escenario: Pregunta sin responder
    Dado que el formulario tiene 2 preguntas
    Cuando el estudiante responde solo una y envía
    Entonces el sistema no envía el reclamo
    Y resalta la pregunta pendiente

  @US10-E3 @error
  Escenario: Reclamo duplicado
    Dado que el estudiante ya tiene un reclamo “En revisión” para el objeto
    Cuando intenta reclamarlo de nuevo
    Entonces el sistema muestra “Ya tienes un reclamo en revisión”

  @US10-E4 @error
  Esquema del escenario: Estado del objeto no permite reclamar
    Dado que el objeto está en estado “<estado>”
    Cuando el estudiante intenta reclamarlo
    Entonces el sistema “<resultado>”

    Ejemplos:
      | estado           | resultado                                          |
      | En custodia      | permite enviar el reclamo                          |
      | En almacén       | permite enviar el reclamo                          |
      | Reclamo aprobado | muestra “Este objeto ya tiene un reclamo aprobado” |
      | Devuelto         | muestra “Este objeto ya no está disponible”        |

  @US10-E5 @seguridad
  Escenario: Sin sesión institucional
    Dado que el usuario no inició sesión
    Cuando presiona “Reclamar”
    Entonces el sistema lo redirige al inicio de sesión
