@US14 @EP02
Feature: Identificar cambios del plan
  Como coordinador logístico,
  quiero identificar los cambios entre versiones del plan
  para determinar qué aspectos requieren una nueva revisión.

#-----------------------------------------------------------------------------

  @AT-US14-01
  Scenario: El coordinador cambia el largo de un bulto en V2
    Given que B01 mide 1 m de largo en V1 y la distribución utiliza ese valor
    When el coordinador guarda V2 con un largo de 1,2 m
    Then el sistema muestra el cambio y señala la distribución anterior como pendiente de revisión

#-----------------------------------------------------------------------------

  @AT-US14-02
  Scenario: El coordinador abre la versión anterior del plan
    Given que el plan tiene las versiones V1 y V2
    When el coordinador abre V1
    Then el sistema muestra sus datos originales y la identifica como versión histórica
