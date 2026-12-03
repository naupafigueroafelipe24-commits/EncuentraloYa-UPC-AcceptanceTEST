# language: es
@EP09 @US44 @funcional
Característica: US44 - Ocultar datos personales en el chat
  Como estudiante de la UPC
  Quiero que el chat oculte teléfonos y correos personales
  Para proteger mis datos sin depender de redes sociales

  @US44-E1 @seguridad
  Esquema del escenario: Ocultar datos personales
    Dado que un usuario escribe “<mensaje>” en el chat
    Cuando lo envía
    Entonces el destinatario ve “<visible>”

    Ejemplos:
      | mensaje                    | visible                    |
      | Llámame al 987654321       | Llámame al [dato oculto]   |
      | Mi correo es ana@gmail.com | Mi correo es [dato oculto] |
      | Escríbeme a ana@upc.edu.pe | Escríbeme a [dato oculto]  |
      | Ya estoy en la caseta      | Ya estoy en la caseta      |

  @US44-E2 @seguridad
  Escenario: Número con separadores
    Dado que un usuario escribe un teléfono con espacios, por ejemplo “9 8 7 6 5 4 3 2 1”
    Cuando lo envía
    Entonces el sistema lo reconoce y lo oculta

  @US44-E3 @alterno
  Escenario: Advertencia al emisor
    Dado que el sistema ocultó un dato personal
    Entonces el emisor ve la advertencia “Por seguridad no se comparten datos personales”
