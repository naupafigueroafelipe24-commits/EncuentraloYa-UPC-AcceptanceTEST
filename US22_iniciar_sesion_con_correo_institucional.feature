# language: es
@EP05 @US22 @funcional
Característica: US22 - Iniciar sesión con correo institucional
  Como usuario de la comunidad universitaria
  Quiero iniciar sesión con mi correo institucional (@upc.edu.pe)
  Para proteger mis datos personales y validar mi identidad

  @US22-E1 @feliz
  Escenario: Ingreso con credenciales válidas
    Dado que un usuario tiene una cuenta @upc.edu.pe
    Cuando ingresa sus credenciales válidas
    Entonces el sistema le da acceso
    Y lo redirige a la pantalla de su rol

  @US22-E2 @error
  Esquema del escenario: Correo no autorizado
    Dado que un usuario ingresa el correo “<correo>”
    Cuando intenta iniciar sesión
    Entonces el sistema muestra “<mensaje>”

    Ejemplos:
      | correo         | mensaje                         |
      | juan@gmail.com | Usuario no autorizado           |
      | juan@upc.edu   | Usuario no autorizado           |
      |                | Ingresa tu correo institucional |

  @US22-E3 @error
  Escenario: Contraseña incorrecta
    Dado que un usuario ingresa una contraseña errónea
    Cuando intenta iniciar sesión
    Entonces el sistema muestra “Credenciales incorrectas” sin indicar cuál dato falló

  @US22-E4 @seguridad
  Escenario: Bloqueo por intentos fallidos
    Dado que un usuario falló 5 intentos seguidos
    Cuando intenta un sexto intento
    Entonces el sistema bloquea el acceso por 15 minutos

  @US22-E5 @limite
  Escenario: Sesión por inactividad
    Dado que un usuario estuvo inactivo 30 minutos
    Cuando intenta realizar una acción
    Entonces el sistema cierra la sesión y pide iniciar sesión nuevamente
