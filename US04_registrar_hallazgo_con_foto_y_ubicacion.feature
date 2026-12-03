# language: es
@EP02 @US04 @core_business
Característica: US04 - Registrar hallazgo con foto y ubicación
  Como personal de custodia
  Quiero registrar un nuevo objeto subiendo su foto, categoría y ubicación
  Para que la comunidad lo vea de inmediato en el catálogo

  @US04-E1 @feliz
  Escenario: Registrar y publicar hallazgo
    Dado que el personal de custodia está en el formulario de registro
    Cuando sube la foto, elige categoría, sede y lugar y presiona “Guardar hallazgo”
    Entonces el sistema publica el objeto en el catálogo con estado “En custodia”
    Y muestra la confirmación de registro

  @US04-E2 @error
  Esquema del escenario: Campos obligatorios vacíos
    Dado que el personal de custodia está en el formulario
    Cuando deja vacío el campo “<campo>” y guarda
    Entonces el sistema no guarda el hallazgo
    Y resalta el campo “<campo>” con el mensaje “Campo obligatorio”

    Ejemplos:
      | campo              |
      | foto               |
      | categoría          |
      | sede               |
      | lugar del hallazgo |

  @US04-E3 @error
  Esquema del escenario: Archivo de imagen no válido
    Dado que el personal de custodia sube un archivo “<archivo>”
    Cuando intenta guardar
    Entonces el sistema muestra “<mensaje>”

    Ejemplos:
      | archivo       | mensaje                             |
      | foto.gif      | Formato no permitido. Usa JPG o PNG |
      | documento.pdf | Formato no permitido. Usa JPG o PNG |
      | foto de 8 MB  | La imagen supera los 5 MB           |

  @US04-E4 @alterno
  Escenario: Conexión caída al guardar
    Dado que el personal de custodia completó el formulario
    Cuando pierde la conexión al presionar “Guardar hallazgo”
    Entonces el sistema conserva los datos ingresados
    Y permite reintentar el guardado
