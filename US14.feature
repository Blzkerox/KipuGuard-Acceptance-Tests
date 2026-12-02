# language: es
@US14 @EP02
Característica: Identificar cambios del plan
  Como coordinador logístico, quiero identificar los cambios entre versiones del plan para determinar qué aspectos requieren una nueva revisión.

  @AT-US14-01
  Escenario: Cambio de dimensiones
    Dado que B01 mide 1 m de largo en V1 y la distribución utiliza ese valor
    Cuando el coordinador guarda V2 con un largo de 1,2 m
    Entonces el sistema muestra el cambio y señala la distribución anterior como pendiente de revisión
  @AT-US14-02
  Escenario: Consulta histórica
    Dado que el plan tiene las versiones V1 y V2
    Cuando el coordinador abre V1
    Entonces el sistema muestra sus datos originales y la identifica como versión histórica
