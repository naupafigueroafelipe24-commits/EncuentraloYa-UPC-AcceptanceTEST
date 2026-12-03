# language: es
@EP04 @US20 @funcional
Característica: US20 - Renovar un QR vencido
  Como estudiante de la UPC
  Quiero renovar mi código QR cuando venza
  Para no repetir todo el reclamo si no pude ir en las primeras 48 horas

  @US20-E1 @feliz
  Escenario: Renovar código
    Dado que el QR del estudiante está vencido
    Cuando presiona “Renovar código de recojo”
    Entonces el sistema emite un nuevo QR con 48 horas de vigencia
    Y el código anterior queda invalidado

  @US20-E2 @limite
  Escenario: Máximo de renovaciones
    Dado que el estudiante ya renovó el código 2 veces
    Cuando intenta renovar otra vez
    Entonces el sistema indica “Acércate a la caseta de tu sede”

  @US20-E3 @error
  Escenario: Objeto no disponible
    Dado que el objeto ya fue devuelto o dado de baja
    Cuando el estudiante intenta renovar
    Entonces el sistema muestra “Este objeto ya no está disponible”

  @US20-E4 @seguridad
  Escenario: Código anterior inválido
    Dado que el estudiante renovó su QR
    Cuando custodia escanea el código anterior
    Entonces el sistema lo rechaza como “Código no válido”
