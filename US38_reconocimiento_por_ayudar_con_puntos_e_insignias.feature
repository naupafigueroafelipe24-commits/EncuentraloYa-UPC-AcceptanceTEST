# language: es
@EP08 @US38 @funcional
Característica: US38 - Reconocimiento por ayudar con puntos e insignias
  Como estudiante de la UPC
  Quiero ganar puntos e insignias en mi perfil cuando se devuelva un objeto que reporté
  Para fomentar una cultura de honestidad en el campus

  @US38-E1 @feliz
  Escenario: Sumar puntos
    Dado que un objeto reportado por un estudiante pasa a “Cerrado y Devuelto”
    Cuando custodia confirma la entrega
    Entonces el sistema suma 10 puntos al perfil de quien lo reportó

  @US38-E2 @alterno
  Esquema del escenario: Insignias por devoluciones
    Dado que el estudiante acumula “<devoluciones>” devolución(es)
    Entonces el perfil muestra la insignia “<insignia>”

    Ejemplos:
      | devoluciones | insignia          |
      | 1            | Buen samaritano   |
      | 5            | Aliado del campus |
      | 10           | Guardián UPC      |

  @US38-E3 @alterno
  Escenario: Objeto registrado por custodia
    Dado que el objeto fue registrado por custodia
    Cuando se confirma la entrega
    Entonces el sistema no otorga puntos

  @US38-E4 @seguridad
  Escenario: Reclamo del propio reportante
    Dado que el estudiante que reportó el objeto es quien lo reclama
    Cuando se confirma la entrega
    Entonces el sistema no otorga puntos
