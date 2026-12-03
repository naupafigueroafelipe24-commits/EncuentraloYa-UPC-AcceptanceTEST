# language: es
@EP04 @US18 @funcional
Característica: US18 - Escanear QR y confirmar la entrega
  Como personal de custodia
  Quiero escanear el código QR del estudiante
  Para confirmar la entrega presencial sin usar cuadernos físicos

  @US18-E1 @feliz
  Escenario: Entrega con QR válido
    Dado que el estudiante muestra su QR aprobado y vigente
    Cuando custodia lo escanea con la cámara
    Entonces el sistema muestra los datos del reclamo
    Y al confirmar marca el caso como “Cerrado y Devuelto” con hora y custodio

  @US18-E2 @error
  Esquema del escenario: QR no válido o usado
    Dado que custodia escanea un QR “<tipo de QR>”
    Entonces el sistema muestra “<mensaje>” y no cierra el caso

    Ejemplos:
      | tipo de QR   | mensaje                  |
      | alterado     | Código no válido         |
      | ya utilizado | Este código ya fue usado |
      | vencido      | Código vencido           |

  @US18-E3 @alterno
  Escenario: QR delegado
    Dado que el QR fue delegado a un tercero
    Cuando custodia lo escanea
    Entonces el sistema muestra los nombres del estudiante y del tercero autorizado para verificar su identidad

  @US18-E4 @alterno
  Escenario: Cámara sin permiso
    Dado que el dispositivo no concedió permiso de cámara
    Cuando custodia abre el escáner
    Entonces el sistema permite ingresar el código manualmente

  @US18-E5 @seguridad
  Escenario: QR de otra sede
    Dado que el QR corresponde a un objeto de otra sede
    Cuando custodia lo escanea
    Entonces el sistema indica la sede correcta y no cierra el caso
