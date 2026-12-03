# language: es
@EP09 @US41 @funcional
Característica: US41 - Publicar aviso de resguardo temporal
  Como docente o estudiante de la UPC
  Quiero dejar un aviso rápido de resguardo temporal indicando el aula o caseta donde quedó el objeto
  Para avisar al dueño de inmediato

  @US41-E1 @feliz
  Escenario: Publicar aviso
    Dado que alguien encontró un objeto en clase
    Cuando publica el aviso con el aula y una hora límite posterior a la actual
    Entonces el sistema muestra el aviso en el catálogo

  @US41-E2 @error
  Escenario: Hora límite pasada
    Dado que el usuario indica una hora anterior a la actual
    Cuando publica
    Entonces el sistema muestra “La hora límite debe ser futura”

  @US41-E3 @error
  Escenario: Sin ubicación
    Dado que el usuario no indica aula ni caseta
    Cuando publica
    Entonces el sistema muestra “Indica dónde quedó el objeto”

  @US41-E4 @limite
  Escenario: Plazo máximo
    Dado que el usuario indica una hora límite mayor a 4 horas
    Cuando publica
    Entonces el sistema muestra “El resguardo temporal dura máximo 4 horas”

  @US41-E5 @seguridad
  Escenario: Acceso sin sesión
    Dado que un visitante no inició sesión
    Cuando intenta publicar un aviso
    Entonces el sistema lo redirige al inicio de sesión
