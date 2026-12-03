# language: es
@EP04 @US19 @funcional
Característica: US19 - Vigencia de 48 horas del QR
  Como personal de custodia
  Quiero que el código QR de recojo expire a las 48 horas de emitido
  Para que no queden códigos activos sin control

  @US19-E1 @feliz
  Esquema del escenario: QR dentro de la vigencia
    Dado que un QR fue emitido hace “<tiempo>”
    Cuando custodia lo escanea
    Entonces el sistema lo considera “<resultado>”

    Ejemplos:
      | tiempo              | resultado |
      | 1 hora              | vigente   |
      | 47 horas 59 minutos | vigente   |
      | 48 horas 1 minuto   | vencido   |
      | 72 horas            | vencido   |

  @US19-E2 @alterno
  Escenario: Estudiante ve el vencimiento
    Dado que el reclamo tiene un QR vigente
    Cuando el estudiante abre su detalle
    Entonces ve la fecha y hora en que vence el código

  @US19-E3 @alterno
  Escenario: QR vencido
    Dado que pasaron más de 48 horas sin usar el QR
    Cuando el estudiante abre su reclamo
    Entonces el sistema muestra el código como “Vencido”
    Y habilita “Renovar código de recojo”
