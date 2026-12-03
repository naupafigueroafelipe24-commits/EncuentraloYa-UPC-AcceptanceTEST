# language: es
@EP05 @US26 @funcional
Característica: US26 - Crear y activar o desactivar cuentas de custodia
  Como administrador del sistema UPC
  Quiero crear, activar y desactivar las cuentas del personal de custodia
  Para mantener el acceso al día cuando cambien turnos o personal

  @US26-E1 @feliz
  Escenario: Crear cuenta
    Dado que el administrador está en “Gestión de Personal”
    Cuando crea la cuenta de un agente con correo @upc.edu.pe, rol y sede
    Entonces la cuenta queda activa y el agente puede iniciar sesión

  @US26-E2 @feliz
  Escenario: Desactivar cuenta
    Dado que existe una cuenta activa de custodia
    Cuando el administrador la desactiva
    Entonces el agente ya no puede iniciar sesión

  @US26-E3 @error
  Escenario: Correo duplicado
    Dado que ya existe una cuenta con el correo indicado
    Cuando el administrador intenta crearla de nuevo
    Entonces el sistema muestra “El correo ya está registrado”

  @US26-E4 @error
  Escenario: Correo no institucional
    Dado que el administrador ingresa “agente@gmail.com”
    Cuando intenta crear la cuenta
    Entonces el sistema muestra “Solo se permiten correos @upc.edu.pe”

  @US26-E5 @seguridad
  Escenario: Último administrador
    Dado que solo existe un administrador activo
    Cuando intenta desactivarse a sí mismo
    Entonces el sistema lo impide
