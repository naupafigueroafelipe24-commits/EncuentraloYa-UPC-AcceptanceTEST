# language: es
@EP03 @US14 @funcional
Característica: US14 - Rechazar reclamo indicando el motivo
  Como personal de custodia
  Quiero rechazar un reclamo indicando el motivo
  Para que el estudiante sepa por qué no fue aprobado

  @US14-E1 @feliz
  Esquema del escenario: Rechazar con motivo
    Dado que las respuestas no coinciden con el objeto
    Cuando custodia presiona “Rechazar” y elige el motivo “<motivo>”
    Entonces el reclamo pasa a “Rechazado”
    Y el estudiante recibe el motivo

    Ejemplos:
      | motivo                  |
      | Respuestas no coinciden |
      | Evidencia insuficiente  |
      | Otro                    |

  @US14-E2 @error
  Escenario: Rechazo sin motivo
    Dado que custodia presiona “Rechazar”
    Cuando no indica motivo
    Entonces el sistema muestra “El motivo es obligatorio”

  @US14-E3 @error
  Escenario: Motivo “Otro” sin detalle
    Dado que custodia elige el motivo “Otro”
    Cuando deja el detalle vacío
    Entonces el sistema muestra “Describe el motivo (mínimo 10 caracteres)”

  @US14-E4 @alterno
  Escenario: Habilita segunda validación
    Dado que un reclamo fue rechazado
    Entonces el estudiante puede enviar una segunda validación
