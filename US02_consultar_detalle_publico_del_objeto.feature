# language: es
@EP01 @US02 @core_business
Característica: US02 - Consultar detalle público del objeto
  Como estudiante de la UPC
  Quiero acceder al detalle público de un objeto hallado
  Para reconocer visualmente si se trata de mi pertenencia

  @US02-E1 @feliz
  Escenario: Ver ficha pública
    Dado que el catálogo muestra el objeto “Termo azul”
    Cuando el estudiante hace clic en su tarjeta
    Entonces el sistema muestra fecha de hallazgo, sede, lugar aproximado y foto parcial
    Y muestra el botón “Reclamar”

  @US02-E2 @seguridad
  Escenario: Ficha sin datos privados
    Dado que el estudiante abre la ficha de un objeto
    Entonces el sistema no muestra la pregunta privada, la respuesta esperada ni el nombre de quien lo registró

  @US02-E3 @error
  Escenario: Objeto ya devuelto
    Dado que el objeto cambió a “Devuelto” mientras el estudiante tenía abierta la ficha
    Cuando el estudiante actualiza la ficha
    Entonces el sistema muestra “Este objeto ya no está disponible”
    Y lo redirige al catálogo

  @US02-E4 @alterno
  Escenario: Volver conservando filtros
    Dado que el estudiante llegó a la ficha desde un catálogo filtrado
    Cuando presiona “Volver”
    Entonces el catálogo conserva los filtros aplicados
