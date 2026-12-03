# language: es
@EP05 @US24 @funcional
Característica: US24 - Notificación push al aprobar el reclamo
  Como estudiante de la UPC
  Quiero recibir una notificación push cuando mi reclamo sea aprobado
  Para saber en qué momento debo acercarme a recoger mi objeto

  @US24-E1 @feliz
  Escenario: Push al aprobar
    Dado que custodia aprueba un reclamo
    Cuando la acción se guarda
    Entonces el estudiante recibe una notificación push con el mensaje “Tu reclamo fue aprobado”

  @US24-E2 @alterno
  Escenario: Abrir la notificación
    Dado que el estudiante recibió el push
    Cuando lo toca
    Entonces la app abre “Mis Reclamos” en el reclamo aprobado

  @US24-E3 @alterno
  Escenario: Push deshabilitado
    Dado que el estudiante no habilitó las notificaciones push
    Cuando custodia aprueba el reclamo
    Entonces el aviso queda disponible en la bandeja de notificaciones de la app

  @US24-E4 @error
  Escenario: Falla del servicio push
    Dado que el servicio push no responde
    Cuando custodia aprueba el reclamo
    Entonces el sistema reintenta el envío hasta 3 veces
    Y registra el error

  @US24-E5 @seguridad
  Escenario: Contenido del mensaje
    Dado que se envía un push
    Entonces el mensaje no incluye las preguntas ni las respuestas de validación
