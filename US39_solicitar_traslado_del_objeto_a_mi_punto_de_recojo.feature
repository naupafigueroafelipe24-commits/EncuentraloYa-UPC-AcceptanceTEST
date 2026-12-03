# language: es
@EP09 @US39 @funcional
Característica: US39 - Solicitar traslado del objeto a mi punto de recojo
  Como estudiante de la UPC
  Quiero pedir que trasladen un objeto hallado en otro pabellón o sede a mi punto habitual de recojo
  Para no cruzar todo el campus entre clases

  @US39-E1 @feliz
  Escenario: Solicitar traslado
    Dado que el estudiante ve su objeto en otro pabellón o sede
    Cuando elige su punto habitual y envía la solicitud
    Entonces el sistema registra el pedido “Pendiente” para custodia
    Y le avisará cuando esté listo

  @US39-E2 @error
  Escenario: Solicitud duplicada
    Dado que ya existe una solicitud activa para el objeto
    Cuando el estudiante intenta enviar otra
    Entonces el sistema muestra “Ya tienes una solicitud de traslado en curso”

  @US39-E3 @alterno
  Escenario: Cancelar solicitud
    Dado que la solicitud está “Pendiente”
    Cuando el estudiante la cancela
    Entonces el sistema cambia su estado a “Cancelada”

  @US39-E4 @limite
  Escenario: Objeto ya en mi punto
    Dado que el objeto ya está en el punto elegido
    Cuando el estudiante intenta solicitar traslado
    Entonces el sistema muestra “El objeto ya está en tu punto de recojo”
