# language: es
@EP09 @US43 @funcional
Característica: US43 - Chat interno vinculado al reclamo
  Como estudiante de la UPC
  Quiero enviar y recibir mensajes cortos dentro de la app vinculados a mi reclamo
  Para coordinar la entrega sin dar mi teléfono ni mi correo personal

  @US43-E1 @feliz
  Escenario: Enviar y recibir mensajes
    Dado que existe un reclamo activo
    Cuando el estudiante o custodia escribe un mensaje en el chat del caso
    Entonces el mensaje llega al otro participante dentro de la app

  @US43-E2 @error
  Escenario: Mensaje vacío
    Dado que el estudiante abre el chat
    Cuando presiona “Enviar” sin texto
    Entonces el sistema no envía nada

  @US43-E3 @limite
  Escenario: Longitud máxima
    Dado que el estudiante escribe un mensaje de más de 300 caracteres
    Cuando intenta enviar
    Entonces el sistema muestra “Máximo 300 caracteres”

  @US43-E4 @alterno
  Escenario: Reclamo cerrado
    Dado que el reclamo está “Cerrado y Devuelto”
    Cuando el estudiante abre el chat
    Entonces el chat está en modo solo lectura

  @US43-E5 @seguridad
  Escenario: Solo participantes
    Dado que un usuario no participa en el reclamo
    Cuando intenta abrir su chat
    Entonces el sistema responde “No tienes permiso”
