# language: es
@EP07 @US31 @funcional
Característica: US31 - Exportar historial de objetos a Excel
  Como gestor de objetos perdidos
  Quiero descargar en Excel el historial de objetos ingresados y devueltos por rango de fechas
  Para sustentar las auditorías de inventario de la universidad

  @US31-E1 @feliz
  Escenario: Exportar un mes
    Dado que el gestor está en el panel de reportes
    Cuando selecciona el rango de un mes y presiona “Exportar a Excel”
    Entonces se descarga un archivo .xlsx con todos los movimientos registrados

  @US31-E2 @alterno
  Escenario: Sin movimientos
    Dado que no hubo movimientos en el rango elegido
    Cuando el gestor exporta
    Entonces el sistema muestra “No hay movimientos en el rango seleccionado”
    Y no genera archivo

  @US31-E3 @error
  Escenario: Rango inválido
    Dado que la fecha final es anterior a la inicial
    Cuando el gestor exporta
    Entonces el sistema muestra “La fecha final debe ser posterior a la inicial”

  @US31-E4 @limite
  Escenario: Rango máximo
    Dado que el gestor elige un rango mayor a 12 meses
    Cuando exporta
    Entonces el sistema muestra “El rango máximo es de 12 meses”

  @US31-E5 @seguridad
  Escenario: Solo gestor o administrador
    Dado que un usuario con rol Estudiante
    Cuando intenta abrir el panel de reportes
    Entonces el sistema responde “No tienes permiso”
