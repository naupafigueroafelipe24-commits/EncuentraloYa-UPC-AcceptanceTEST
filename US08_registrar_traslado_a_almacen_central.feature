# language: es
@EP02 @US08 @core_business
Característica: US08 - Registrar traslado a almacén central
  Como personal de custodia
  Quiero registrar cuando un objeto pasa de un pabellón al almacén central
  Para que siempre se sepa dónde debe recogerlo el dueño

  @US08-E1 @feliz
  Escenario: Trasladar al almacén central
    Dado que un objeto está en un pabellón
    Cuando custodia registra su traslado al almacén central
    Entonces la ficha muestra el nuevo punto de recojo
    Y el historial guarda origen, destino, fecha y responsable

  @US08-E2 @error
  Escenario: Sin destino
    Dado que custodia inicia un traslado
    Cuando guarda sin elegir destino
    Entonces el sistema muestra “Selecciona el destino”

  @US08-E3 @alterno
  Escenario: Objeto con reclamo aprobado
    Dado que el objeto tiene un reclamo aprobado
    Cuando custodia lo traslada
    Entonces el estudiante recibe un aviso con el nuevo punto de recojo

  @US08-E4 @limite
  Escenario: Objeto devuelto
    Dado que el objeto está en estado “Devuelto”
    Cuando custodia intenta trasladarlo
    Entonces el sistema muestra “No se puede trasladar un objeto devuelto”
