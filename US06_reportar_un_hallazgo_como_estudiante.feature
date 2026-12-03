# language: es
@EP02 @US06 @core_business
Característica: US06 - Reportar un hallazgo como estudiante
  Como estudiante de la UPC
  Quiero registrar un objeto que encontré indicando la zona y dónde lo dejé
  Para que su dueño lo ubique rápido sin que yo pierda tiempo entre clases

  @US06-E1 @feliz
  Escenario: Reportar hallazgo
    Dado que un estudiante con sesión @upc.edu.pe entra a “Encontré un objeto”
    Cuando sube una foto, elige categoría, pabellón y dónde lo dejó
    Entonces el sistema crea un registro preliminar con estado “Por verificar” visible en el catálogo

  @US06-E2 @error
  Escenario: Campos incompletos
    Dado que el estudiante no indica dónde dejó el objeto
    Cuando envía el reporte
    Entonces el sistema no lo registra
    Y resalta el campo faltante

  @US06-E3 @alterno
  Escenario: Custodia confirma el hallazgo
    Dado que existe un reporte “Por verificar”
    Cuando custodia confirma que recibió el objeto
    Entonces el estado cambia a “En custodia”

  @US06-E4 @seguridad
  Escenario: Acceso sin sesión
    Dado que un usuario no inició sesión
    Cuando intenta abrir “Encontré un objeto”
    Entonces el sistema lo redirige al inicio de sesión
