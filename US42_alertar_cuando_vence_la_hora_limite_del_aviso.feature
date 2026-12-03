# language: es
@EP09 @US42 @funcional
Característica: US42 - Alertar cuando vence la hora límite del aviso
  Como docente o estudiante de la UPC
  Quiero que el sistema me avise si vence la hora límite de mi aviso sin que el objeto haya sido entregado
  Para llevarlo a la caseta a tiempo

  @US42-E1 @feliz
  Escenario: Alerta por vencimiento
    Dado que un aviso llegó a su hora límite sin entrega
    Cuando se ejecuta la verificación
    Entonces el sistema alerta a quien lo publicó y a custodia de la sede

  @US42-E2 @alterno
  Escenario: Aviso ya resuelto
    Dado que el objeto fue entregado en caseta antes de la hora límite
    Cuando se ejecuta la verificación
    Entonces el sistema no envía alerta

  @US42-E3 @alterno
  Escenario: Reprogramar hora
    Dado que el autor recibió la alerta
    Cuando reprograma la hora límite dentro del máximo de 4 horas
    Entonces el aviso sigue activo con la nueva hora
