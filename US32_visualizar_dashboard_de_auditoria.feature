# language: es
@EP07 @US32 @funcional
Característica: US32 - Visualizar dashboard de auditoría
  Como gestor de objetos perdidos
  Quiero ver un dashboard con indicadores de objetos ingresados, devueltos y tiempo promedio de custodia
  Para evaluar la operación de cada sede

  @US32-E1 @feliz
  Escenario: Ver indicadores
    Dado que existen objetos ingresados y devueltos en el mes
    Cuando el gestor abre el dashboard
    Entonces ve el total ingresado, el total devuelto, la tasa de devolución y el tiempo promedio de custodia

  @US32-E2 @alterno
  Escenario: Filtrar por sede
    Dado que el gestor está en el dashboard
    Cuando elige la sede “Villa”
    Entonces los indicadores se recalculan solo para esa sede

  @US32-E3 @alterno
  Escenario: Sin datos
    Dado que no hay objetos en el periodo
    Cuando el gestor abre el dashboard
    Entonces los indicadores muestran 0
    Y aparece “Sin datos para el periodo”
