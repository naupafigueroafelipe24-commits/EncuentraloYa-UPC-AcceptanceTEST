# language: es
@EP08 @US36 @funcional
Característica: US36 - Consultar casetas y horarios por sede
  Como estudiante de la UPC
  Quiero consultar dónde quedan y en qué horario atienden las casetas de Objetos Perdidos de cada campus
  Para ir directo al lugar correcto

  @US36-E1 @feliz
  Esquema del escenario: Ver caseta de mi sede
    Dado que el estudiante entra a “Puntos de Acopio”
    Cuando elige la sede “<sede>”
    Entonces ve el pabellón, el piso y el horario de atención de esa caseta

    Ejemplos:
      | sede       |
      | Monterrico |
      | San Isidro |
      | San Miguel |
      | Villa      |

  @US36-E2 @error
  Escenario: Horario no registrado
    Dado que una sede no tiene horario cargado
    Cuando el estudiante la elige
    Entonces el sistema muestra “Horario no disponible. Consulta en recepción”

  @US36-E3 @alterno
  Escenario: Acceso sin sesión
    Dado que un visitante no inició sesión
    Cuando abre “Puntos de Acopio”
    Entonces puede ver el directorio
