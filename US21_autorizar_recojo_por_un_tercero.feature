# language: es
@EP04 @US21 @funcional
Característica: US21 - Autorizar recojo por un tercero
  Como estudiante de la UPC
  Quiero autorizar con su correo institucional a un compañero para que recoja mi objeto aprobado
  Para recuperarlo a tiempo si no puedo asistir ese día

  @US21-E1 @feliz
  Escenario: Autorizar a un compañero
    Dado que el estudiante tiene un reclamo aprobado
    Cuando ingresa el correo “ana.perez@upc.edu.pe” de un compañero registrado y confirma
    Entonces el sistema genera un QR delegado ligado a ambos usuarios
    Y notifica al compañero

  @US21-E2 @error
  Esquema del escenario: Correo no válido
    Dado que el estudiante ingresa el correo “<correo>”
    Cuando confirma
    Entonces el sistema muestra “<mensaje>”

    Ejemplos:
      | correo              | mensaje                              |
      | ana@gmail.com       | Solo se permiten correos @upc.edu.pe |
      | noexiste@upc.edu.pe | El compañero no está registrado      |
      |                     | Ingresa un correo                    |

  @US21-E3 @limite
  Escenario: Un solo tercero
    Dado que el estudiante ya autorizó a un compañero
    Cuando intenta autorizar a otro
    Entonces el sistema pide revocar la autorización vigente

  @US21-E4 @alterno
  Escenario: Revocar autorización
    Dado que existe un QR delegado
    Cuando el estudiante presiona “Revocar autorización”
    Entonces el QR delegado queda inválido
    Y se mantiene el QR original
