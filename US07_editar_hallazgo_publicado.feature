# language: es
@EP02 @US07 @core_business
Característica: US07 - Editar hallazgo publicado
  Como personal de custodia
  Quiero editar los datos de un objeto ya publicado
  Para corregir errores cometidos durante el registro rápido en horas punta

  @US07-E1 @feliz
  Escenario: Editar y publicar cambios
    Dado que un objeto figura en el catálogo
    Cuando custodia cambia la categoría a “Accesorios” y guarda
    Entonces la ficha pública se actualiza al instante
    Y el sistema registra quién y cuándo hizo el cambio

  @US07-E2 @error
  Escenario: Borrar un campo obligatorio
    Dado que custodia edita un objeto
    Cuando vacía la sede y guarda
    Entonces el sistema no guarda
    Y muestra “Campo obligatorio”

  @US07-E3 @limite
  Escenario: Edición simultánea
    Dado que otro usuario modificó el objeto mientras custodia lo editaba
    Cuando custodia guarda
    Entonces el sistema muestra “El objeto fue modificado por otro usuario. Recarga para continuar”
