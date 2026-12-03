# language: es
@EP09 @US40 @funcional
Característica: US40 - Atender solicitud de traslado
  Como personal de custodia
  Quiero atender las solicitudes de traslado de objetos
  Para que el estudiante recoja en su punto habitual

  @US40-E1 @feliz
  Escenario: Marcar traslado como listo
    Dado que custodia tiene solicitudes de traslado pendientes
    Cuando traslada el objeto y presiona “Listo en punto de recojo”
    Entonces el estado cambia a “Listo”
    Y el estudiante recibe el aviso

  @US40-E2 @alterno
  Escenario: Rechazar traslado
    Dado que custodia no puede atender una solicitud
    Cuando la rechaza indicando el motivo
    Entonces el estudiante recibe el motivo

  @US40-E3 @alterno
  Escenario: Sin solicitudes
    Dado que no hay solicitudes pendientes
    Cuando custodia abre la bandeja
    Entonces el sistema muestra “No hay traslados pendientes”
