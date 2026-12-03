# language: es
@EP01 @NF01 @no_funcional
Característica: NF01 - Privacidad de la ficha pública
  Como estudiante de la UPC
  Quiero que el detalle público de un objeto no muestre datos sensibles ni las características usadas para validar la propiedad
  Para que nadie pueda reclamar un objeto que no es suyo

  @NF01-E1 @seguridad
  Esquema del escenario: Campos visibles e invisibles
    Dado que un objeto tiene todos sus datos registrados
    Cuando cualquier usuario abre su ficha pública
    Entonces el campo “<campo>” está “<visibilidad>”

    Ejemplos:
      | campo               | visibilidad |
      | foto parcial        | visible     |
      | categoría           | visible     |
      | sede                | visible     |
      | fecha de hallazgo   | visible     |
      | pregunta privada    | oculto      |
      | nombre del custodio | oculto      |
      | número de documento | oculto      |

  @NF01-E2 @seguridad
  Escenario: Consulta por API sin sesión
    Dado que un usuario no tiene sesión iniciada
    Cuando consulta el detalle del objeto por API
    Entonces la respuesta no incluye ningún campo privado

  @NF01-E3 @seguridad
  Escenario: Documento en la foto
    Dado que la foto de un carné contiene número y nombre legibles
    Cuando el sistema publica la ficha
    Entonces la foto pública muestra esos datos difuminados
