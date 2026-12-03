# language: es
@EP04 @US17 @funcional
Característica: US17 - Generar código QR de recojo al aprobar
  Como estudiante de la UPC
  Quiero recibir un código QR único cuando mi reclamo sea aprobado
  Para recoger mi objeto en la caseta sin trámites adicionales

  @US17-E1 @feliz
  Escenario: Generar QR al aprobar
    Dado que custodia aprobó un reclamo
    Cuando el sistema guarda la aprobación
    Entonces genera un código QR único asociado al reclamo
    Y el estudiante lo ve en “Mis Reclamos”

  @US17-E2 @seguridad
  Escenario: QR sin datos personales
    Dado que se generó un código QR
    Entonces el QR contiene solo un identificador cifrado y no incluye nombre, correo ni código de alumno

  @US17-E3 @error
  Escenario: Falla al generar
    Dado que ocurre un error al generar el QR
    Cuando custodia aprueba el reclamo
    Entonces el sistema registra el error
    Y permite regenerar el código sin repetir la aprobación

  @US17-E4 @alterno
  Escenario: Reclamo rechazado
    Dado que un reclamo fue rechazado
    Entonces el sistema no genera ningún código QR
