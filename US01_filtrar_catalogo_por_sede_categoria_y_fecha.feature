# language: es
@EP01 @US01 @core_business
Característica: US01 - Filtrar catálogo por sede, categoría y fecha
  Como estudiante de la UPC
  Quiero filtrar los objetos del catálogo por sede, categoría y fecha
  Para localizar mi pertenencia sin revisar toda la lista

  Antecedentes:
    Dado que el catálogo contiene los siguientes objetos hallados
      | id | objeto           | sede        | categoría   | fecha_hallazgo |
      | 1  | Laptop Lenovo    | Monterrico  | Tecnología  | hoy            |
      | 2  | Termo azul       | San Isidro  | Accesorios  | hace 3 días    |
      | 3  | Carné TIU        | Monterrico  | Documentos  | hace 10 días   |
      | 4  | Cargador Samsung | Monterrico  | Tecnología  | hace 2 días    |
      | 5  | Mochila negra    | Villa       | Accesorios  | hace 20 días   |

  @US01-E1 @feliz
  Esquema del escenario: Filtrar por sede y categoría
    Dado que el estudiante está en el catálogo
    Cuando selecciona la sede “<sede>” y la categoría “<categoría>”
    Entonces el sistema muestra solo los objetos que cumplen ambas condiciones
    Y muestra “<cantidad>” resultado(s)

    Ejemplos:
      | sede       | categoría  | cantidad |
      | Monterrico | Tecnología | 2        |
      | Monterrico | Documentos | 1        |
      | San Isidro | Accesorios | 1        |
      | Villa      | Accesorios | 1        |

  @US01-E2 @feliz
  Escenario: Filtrar por rango de fechas
    Dado que el estudiante está en el catálogo
    Cuando selecciona el rango “Últimos 7 días”
    Entonces el sistema muestra solo los objetos hallados en ese rango

  @US01-E3 @alterno
  Escenario: Búsqueda sin resultados
    Dado que el estudiante está en el catálogo
    Cuando aplica la sede “Villa” y la categoría “Tecnología”
    Entonces el sistema muestra “No se encontraron objetos con esos filtros”
    Y ofrece la opción “Limpiar filtros”

  @US01-E4 @alterno
  Escenario: Limpiar filtros
    Dado que el estudiante tiene filtros aplicados
    Cuando presiona “Limpiar filtros”
    Entonces el sistema muestra el catálogo completo ordenado del más reciente al más antiguo

  @US01-E5 @limite
  Escenario: Sin filtros seleccionados
    Dado que el estudiante entra al catálogo por primera vez
    Entonces el sistema muestra todos los objetos disponibles con paginación de 20 por página
