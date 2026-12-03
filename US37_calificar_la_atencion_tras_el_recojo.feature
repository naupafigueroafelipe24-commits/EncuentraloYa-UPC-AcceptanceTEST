# language: es
@EP08 @US37 @funcional
Característica: US37 - Calificar la atención tras el recojo
  Como estudiante de la UPC
  Quiero calificar la rapidez de mi atención tras recoger un objeto
  Para que la universidad evalúe la eficiencia del proceso

  @US37-E1 @feliz
  Escenario: Calificar la atención
    Dado que el estudiante acaba de recoger su objeto
    Cuando abre la plataforma
    Entonces aparece un pop-up opcional para calificar de 1 a 5 estrellas
    Y al enviar, el sistema guarda la calificación

  @US37-E2 @alterno
  Escenario: Omitir la calificación
    Dado que aparece el pop-up
    Cuando el estudiante presiona “Omitir”
    Entonces el sistema cierra el pop-up y no vuelve a mostrarlo para esa entrega

  @US37-E3 @alterno
  Escenario: Calificación baja
    Dado que el estudiante elige 2 estrellas o menos
    Entonces el sistema muestra un campo de comentario opcional

  @US37-E4 @limite
  Escenario: Una calificación por entrega
    Dado que el estudiante ya calificó la entrega
    Cuando intenta calificar de nuevo
    Entonces el sistema no lo permite

  @US37-E5 @alterno
  Escenario: Sin entrega registrada
    Dado que el estudiante no tiene entregas cerradas
    Cuando abre la plataforma
    Entonces no aparece el pop-up
