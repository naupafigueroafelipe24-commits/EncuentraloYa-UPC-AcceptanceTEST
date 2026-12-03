# language: es
@EP03 @US16 @funcional
Característica: US16 - Consultar el estado de mis reclamos
  Como estudiante de la UPC
  Quiero ver una sección “Mis Reclamos” con el estado de cada solicitud
  Para saber cómo va mi trámite sin depender solo de las notificaciones

  @US16-E1 @feliz
  Escenario: Ver mis reclamos
    Dado que el estudiante envió reclamos
    Cuando abre “Mis Reclamos”
    Entonces ve cada reclamo con su objeto, estado y fecha

  @US16-E2 @alterno
  Escenario: Sin reclamos
    Dado que el estudiante no ha enviado reclamos
    Cuando abre “Mis Reclamos”
    Entonces el sistema muestra “Aún no has enviado reclamos”

  @US16-E3 @alterno
  Esquema del escenario: Filtrar por estado
    Dado que el estudiante tiene reclamos en varios estados
    Cuando filtra por “<estado>”
    Entonces solo ve los reclamos en ese estado

    Ejemplos:
      | estado      |
      | En revisión |
      | Aprobado    |
      | Rechazado   |
      | Entregado   |

  @US16-E4 @seguridad
  Escenario: Solo mis reclamos
    Dado que existen reclamos de otros estudiantes
    Cuando el estudiante abre “Mis Reclamos”
    Entonces solo ve los reclamos que él envió
