# language: es
@EP03 @US15 @funcional
Característica: US15 - Reenviar validación tras un rechazo
  Como estudiante de la UPC
  Quiero ver el motivo del rechazo y enviar otra validación
  Para no perder algo mío por dar pocos detalles al inicio

  @US15-E1 @feliz
  Escenario: Reenviar validación
    Dado que el estudiante abre la notificación de rechazo
    Cuando revisa el motivo y envía nuevas respuestas
    Entonces el reclamo vuelve a “En revisión” antes de ir en persona

  @US15-E2 @limite
  Escenario: Máximo de reintentos
    Dado que el estudiante ya envió 2 reintentos
    Cuando abre el reclamo rechazado
    Entonces el sistema indica “Debes acudir a la caseta de tu sede”
    Y no permite más reenvíos

  @US15-E3 @error
  Escenario: Respuestas vacías
    Dado que el estudiante está en la segunda validación
    Cuando envía sin responder
    Entonces el sistema muestra “Responde las preguntas para continuar”

  @US15-E4 @alterno
  Escenario: Segunda validación rechazada
    Dado que custodia rechaza la segunda validación
    Entonces el sistema cierra el reclamo y orienta al estudiante a acudir presencialmente
