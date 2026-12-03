# language: es
@EP01 @US03 @core_business
Característica: US03 - Buscar objetos por palabra clave
  Como estudiante de la UPC
  Quiero buscar objetos escribiendo palabras clave (por ejemplo “cargador Lenovo”)
  Para encontrar lo que perdí sin depender solo de los filtros

  Antecedentes:
    Dado que el catálogo contiene los siguientes objetos hallados
      | id | objeto           | sede        | categoría   | fecha_hallazgo |
      | 1  | Laptop Lenovo    | Monterrico  | Tecnología  | hoy            |
      | 2  | Termo azul       | San Isidro  | Accesorios  | hace 3 días    |
      | 3  | Carné TIU        | Monterrico  | Documentos  | hace 10 días   |
      | 4  | Cargador Samsung | Monterrico  | Tecnología  | hace 2 días    |
      | 5  | Mochila negra    | Villa       | Accesorios  | hace 20 días   |

  @US03-E1 @feliz
  Esquema del escenario: Buscar por palabra clave
    Dado que el estudiante está en el catálogo
    Cuando escribe “<texto>” y busca
    Entonces el sistema muestra solo los objetos cuyo título o descripción coinciden con “<resultado>”

    Ejemplos:
      | texto            | resultado        |
      | TERMO AZUL       | Termo azul       |
      | cargador samsung | Cargador Samsung |
      | cargadór         | Cargador Samsung |

  @US03-E2 @alterno
  Escenario: Sin coincidencias
    Dado que el estudiante está en el catálogo
    Cuando busca “paraguas”
    Entonces el sistema muestra “No encontramos coincidencias”
    Y sugiere usar los filtros

  @US03-E3 @alterno
  Escenario: Combinar palabra clave con filtros
    Dado que el estudiante filtró por la sede “Monterrico”
    Cuando busca “cargador”
    Entonces el sistema muestra solo objetos de Monterrico que coinciden con “cargador”

  @US03-E4 @limite
  Escenario: Texto demasiado corto
    Dado que el estudiante está en el catálogo
    Cuando escribe “ca” y busca
    Entonces el sistema muestra “Ingresa al menos 3 caracteres”
    Y no ejecuta la búsqueda
