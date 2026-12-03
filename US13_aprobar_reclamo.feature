# language: es
@EP03 @US13 @funcional
Característica: US13 - Aprobar reclamo
  Como personal de custodia
  Quiero aprobar un reclamo cuyas respuestas coinciden con el objeto físico
  Para habilitar la entrega al dueño legítimo

  @US13-E1 @feliz
  Escenario: Aprobar reclamo
    Dado que las respuestas coinciden con el objeto físico
    Cuando custodia presiona “Aprobar”
    Entonces el reclamo pasa a “Aprobado”
    Y se habilita la generación del código de recojo

  @US13-E2 @error
  Escenario: Ya existe un reclamo aprobado
    Dado que otro reclamo del mismo objeto ya está “Aprobado”
    Cuando custodia intenta aprobar uno nuevo
    Entonces el sistema muestra “Este objeto ya tiene un reclamo aprobado”

  @US13-E3 @error
  Escenario: Falla de conexión
    Dado que custodia presiona “Aprobar”
    Cuando se pierde la conexión
    Entonces el reclamo conserva su estado “En revisión”
    Y el sistema permite reintentar

  @US13-E4 @alterno
  Escenario: Auditoría
    Dado que custodia aprobó un reclamo
    Entonces el sistema registra el custodio, la fecha y la hora de la aprobación
