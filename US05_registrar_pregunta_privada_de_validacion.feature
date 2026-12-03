# language: es
@EP02 @US05 @core_business
Característica: US05 - Registrar pregunta privada de validación
  Como personal de custodia
  Quiero escribir preguntas privadas sobre detalles no visibles al registrar un hallazgo
  Para comprobar quién es el verdadero dueño

  @US05-E1 @feliz
  Escenario: Guardar pregunta privada
    Dado que custodia registra un objeto nuevo
    Cuando escribe la pregunta “¿Qué llavero tiene?” y guarda
    Entonces el sistema guarda la pregunta asociada al objeto
    Y la pregunta no aparece en la ficha pública

  @US05-E2 @feliz
  Escenario: Pregunta visible al reclamar
    Dado que el objeto tiene una pregunta privada
    Cuando un estudiante presiona “Reclamar”
    Entonces el formulario de reclamo muestra esa pregunta

  @US05-E3 @error
  Escenario: Sin preguntas
    Dado que custodia registra un objeto
    Cuando no escribe ninguna pregunta y guarda
    Entonces el sistema muestra “Ingresa al menos una pregunta de validación”

  @US05-E4 @limite
  Escenario: Máximo de preguntas
    Dado que custodia ya agregó 3 preguntas
    Cuando intenta agregar una cuarta
    Entonces el sistema muestra “Máximo 3 preguntas por objeto”

  @US05-E5 @error
  Escenario: Pregunta demasiado corta
    Dado que custodia escribe una pregunta de menos de 10 caracteres
    Cuando guarda
    Entonces el sistema muestra “La pregunta debe tener entre 10 y 200 caracteres”
