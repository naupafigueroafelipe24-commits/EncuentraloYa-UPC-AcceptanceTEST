# language: es
@EP05 @US25 @funcional
Característica: US25 - Notificación por correo al aprobar el reclamo
  Como estudiante de la UPC
  Quiero recibir un correo institucional cuando mi reclamo sea aprobado
  Para tener las instrucciones de recojo aunque no abra la app

  @US25-E1 @feliz
  Escenario: Correo al aprobar
    Dado que custodia aprueba un reclamo
    Cuando la acción se guarda
    Entonces el estudiante recibe un correo en su cuenta @upc.edu.pe con la sede, el horario y la vigencia de 48 horas

  @US25-E2 @limite
  Escenario: Sin duplicados
    Dado que ya se envió el correo de aprobación
    Cuando el sistema reprocesa la aprobación
    Entonces no envía un segundo correo

  @US25-E3 @error
  Escenario: Correo rebotado
    Dado que el servidor de correo rechaza el mensaje
    Entonces el sistema registra el rebote
    Y mantiene el aviso disponible en la app
