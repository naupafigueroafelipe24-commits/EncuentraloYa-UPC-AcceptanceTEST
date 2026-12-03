# language: es
@EP03 @US12 @funcional
Característica: US12 - Revisar solicitudes de reclamo pendientes
  Como personal de custodia
  Quiero revisar las respuestas y la evidencia enviadas por el estudiante
  Para decidir de manera fundamentada sobre la solicitud

  @US12-E1 @feliz
  Escenario: Ver solicitud pendiente
    Dado que hay reclamos “En revisión” en la sede de custodia
    Cuando custodia abre la bandeja y elige uno
    Entonces el sistema muestra las respuestas, la evidencia y los datos del reclamante

  @US12-E2 @alterno
  Escenario: Sin solicitudes pendientes
    Dado que no hay reclamos “En revisión”
    Cuando custodia abre la bandeja
    Entonces el sistema muestra “No hay solicitudes pendientes”

  @US12-E3 @alterno
  Escenario: Varios reclamos para un objeto
    Dado que 2 estudiantes reclamaron el mismo objeto
    Cuando custodia abre el objeto
    Entonces el sistema muestra ambos reclamos ordenados por fecha para compararlos

  @US12-E4 @seguridad
  Escenario: Reclamos de otra sede
    Dado que custodia pertenece a la sede “Monterrico”
    Cuando abre la bandeja
    Entonces solo ve reclamos de objetos de Monterrico
