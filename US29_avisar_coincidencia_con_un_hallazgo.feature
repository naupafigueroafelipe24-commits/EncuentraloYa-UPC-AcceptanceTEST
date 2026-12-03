# language: es
@EP06 @US29 @funcional
Característica: US29 - Avisar coincidencia con un hallazgo
  Como estudiante de la UPC
  Quiero que el sistema me notifique cuando se registre un objeto que coincida con mi alerta
  Para actuar rápido y recuperarlo

  @US29-E1 @feliz
  Escenario: Notificar posible hallazgo
    Dado que el estudiante tiene una alerta activa
    Cuando custodia registra un objeto con categoría, sede y fecha coincidentes
    Entonces el sistema notifica al estudiante de un posible hallazgo con un enlace a la ficha

  @US29-E2 @alterno
  Esquema del escenario: Umbral de coincidencia
    Dado que se registra un objeto
    Cuando coincide “<categoría>”, “<sede>” y “<fecha>” con una alerta
    Entonces el sistema “<resultado>”

    Ejemplos:
      | categoría | sede | fecha         | resultado   |
      | sí        | sí   | sí (≤ 7 días) | notifica    |
      | sí        | no   | sí (≤ 7 días) | no notifica |
      | sí        | sí   | no            | no notifica |
      | no        | sí   | sí (≤ 7 días) | no notifica |

  @US29-E3 @alterno
  Escenario: Varias alertas coinciden
    Dado que 2 estudiantes tienen alertas compatibles
    Cuando custodia registra el objeto
    Entonces el sistema notifica a ambos

  @US29-E4 @alterno
  Escenario: Alerta cancelada
    Dado que la alerta está “Inactiva”
    Cuando custodia registra un objeto coincidente
    Entonces el sistema no envía notificación

  @US29-E5 @seguridad
  Escenario: Sin datos privados
    Dado que se envía el aviso de coincidencia
    Entonces el mensaje no incluye la pregunta privada ni datos de quien registró el objeto
