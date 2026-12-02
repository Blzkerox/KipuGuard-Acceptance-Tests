@US13 @EP02
Feature: Actualizar observaciones
  Como coordinador logístico,
  quiero actualizar el estado de las observaciones
  para identificar las correcciones pendientes del plan.

#-----------------------------------------------------------------------------

  @AT-US13-01
  Scenario: El coordinador marca una observación como resuelta
    Given que una observación está pendiente y el coordinador ha comprobado su corrección
    When la marca como resuelta
    Then el sistema guarda el estado «Resuelta», el responsable y la fecha de actualización

#-----------------------------------------------------------------------------

  @AT-US13-02
  Scenario: El coordinador consulta las observaciones pendientes
    Given que el plan tiene una observación pendiente y otra resuelta
    When el coordinador consulta el resumen
    Then el sistema muestra una observación en cada estado
