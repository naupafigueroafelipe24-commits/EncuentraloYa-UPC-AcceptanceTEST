# language: es
@EP08 @US35 @funcional
Característica: US35 - Consultar preguntas frecuentes y guías de uso
  Como estudiante de la UPC
  Quiero consultar preguntas frecuentes y guías de uso
  Para saber qué pasos seguir si pierdo o encuentro algo en el campus

  @US35-E1 @feliz
  Escenario: Ver guía de pérdida
    Dado que el usuario ingresa a “Ayuda”
    Cuando despliega la pregunta “Perdí un objeto”
    Entonces ve una guía paso a paso del proceso

  @US35-E2 @feliz
  Escenario: Ver guía de hallazgo
    Dado que el usuario ingresa a “Ayuda”
    Cuando despliega la pregunta “Encontré un objeto”
    Entonces ve los pasos para entregarlo o reportarlo

  @US35-E3 @alterno
  Escenario: Acceso sin sesión
    Dado que un visitante no inició sesión
    Cuando abre “Ayuda”
    Entonces el sistema muestra el contenido sin pedir inicio de sesión
