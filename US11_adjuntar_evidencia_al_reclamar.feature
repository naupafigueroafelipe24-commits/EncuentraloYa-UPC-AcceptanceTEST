# language: es
@EP03 @US11 @funcional
Característica: US11 - Adjuntar evidencia al reclamar
  Como estudiante de la UPC
  Quiero adjuntar una foto o comprobante al reclamar
  Para respaldar que el objeto es mío cuando se trata de cosas genéricas

  @US11-E1 @feliz
  Escenario: Adjuntar evidencia
    Dado que el estudiante llena el reclamo
    Cuando adjunta una imagen JPG y envía
    Entonces custodia puede ver el adjunto al revisar la solicitud

  @US11-E2 @error
  Esquema del escenario: Archivo no permitido
    Dado que el estudiante adjunta “<archivo>”
    Cuando intenta enviar
    Entonces el sistema muestra “<mensaje>”

    Ejemplos:
      | archivo      | mensaje                             |
      | boleta.pdf   | Formato no permitido. Usa JPG o PNG |
      | foto de 9 MB | El archivo supera los 5 MB          |

  @US11-E3 @limite
  Escenario: Máximo de adjuntos
    Dado que el estudiante ya adjuntó 3 archivos
    Cuando intenta adjuntar otro
    Entonces el sistema muestra “Máximo 3 archivos por reclamo”

  @US11-E4 @alterno
  Escenario: Reclamo sin evidencia
    Dado que el estudiante no adjunta archivos
    Cuando envía el reclamo con todas las respuestas
    Entonces el sistema lo acepta porque la evidencia es opcional
