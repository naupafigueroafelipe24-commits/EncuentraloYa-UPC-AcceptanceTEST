# language: es
@EP02 @US09 @core_business
Característica: US09 - Actualizar estado del objeto
  Como personal de custodia
  Quiero cambiar el estado de un objeto a “En almacén” o “Devuelto”
  Para mantener el inventario ordenado y actualizado

  @US09-E1 @feliz
  Escenario: Marcar como devuelto
    Dado que un objeto fue entregado a su dueño
    Cuando custodia cambia su estado a “Devuelto”
    Entonces el sistema lo retira de la vista pública del catálogo

  @US09-E2 @feliz
  Escenario: Marcar como en almacén
    Dado que un objeto está “En custodia”
    Cuando custodia cambia su estado a “En almacén”
    Entonces el objeto sigue visible con el nuevo estado

  @US09-E3 @error
  Escenario: Transición no permitida
    Dado que un objeto está “Devuelto”
    Cuando custodia intenta cambiarlo a “En custodia”
    Entonces el sistema muestra “Transición de estado no permitida”

  @US09-E4 @alterno
  Escenario: Historial de estados
    Dado que custodia cambió el estado de un objeto
    Entonces el sistema registra estado anterior, nuevo, fecha y responsable
