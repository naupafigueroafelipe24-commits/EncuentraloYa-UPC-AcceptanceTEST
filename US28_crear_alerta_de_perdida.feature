# language: es
@EP06 @US28 @funcional
Característica: US28 - Crear alerta de pérdida
  Como estudiante de la UPC
  Quiero registrar una alerta indicando qué objeto perdí y en qué pabellón
  Para que el sistema me avise si alguien lo entrega

  @US28-E1 @feliz
  Escenario: Crear alerta
    Dado que el estudiante está en “Mis alertas de pérdida”
    Cuando describe el objeto, elige categoría, pabellón y fecha aproximada, y guarda
    Entonces el sistema crea la alerta con estado “Activa”

  @US28-E2 @error
  Escenario: Campos obligatorios
    Dado que el estudiante deja vacía la categoría
    Cuando guarda
    Entonces el sistema muestra “Campo obligatorio”

  @US28-E3 @limite
  Escenario: Máximo de alertas
    Dado que el estudiante tiene 5 alertas activas
    Cuando intenta crear otra
    Entonces el sistema muestra “Máximo 5 alertas activas”

  @US28-E4 @seguridad
  Escenario: Alertas privadas
    Dado que existen alertas de otros estudiantes
    Cuando el estudiante abre “Mis alertas de pérdida”
    Entonces solo ve sus propias alertas
