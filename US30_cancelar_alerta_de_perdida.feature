# language: es
@EP06 @US30 @funcional
Característica: US30 - Cancelar alerta de pérdida
  Como estudiante de la UPC
  Quiero cancelar mi alerta de búsqueda de un objeto
  Para dejar de recibir notificaciones innecesarias si ya lo encontré por mi cuenta

  @US30-E1 @feliz
  Escenario: Cancelar búsqueda
    Dado que el estudiante tiene una alerta activa
    Cuando presiona “Cancelar búsqueda” y confirma
    Entonces el estado pasa a “Inactivo”
    Y se detienen las notificaciones

  @US30-E2 @alterno
  Escenario: Descartar la cancelación
    Dado que el sistema pide confirmación
    Cuando el estudiante presiona “Volver”
    Entonces la alerta sigue “Activa”

  @US30-E3 @error
  Escenario: Alerta ya inactiva
    Dado que la alerta ya está “Inactiva”
    Cuando el estudiante abre la alerta
    Entonces el botón “Cancelar búsqueda” no está disponible
