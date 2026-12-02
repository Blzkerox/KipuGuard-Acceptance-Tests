@US06 @EP03
Feature: Comparar distribuciones
  Como responsable de importaciones,
  quiero comparar distribuciones del mismo pedido
  para seleccionar una alternativa según el aprovechamiento del espacio y las restricciones de carga.

#-----------------------------------------------------------------------------

  @AT-US06-01
  Scenario: El responsable compara dos distribuciones equivalentes
    Given que existen dos distribuciones de la misma versión del pedido
    When el responsable las compara
    Then el sistema muestra la ocupación, el peso total y las restricciones de cada alternativa en las mismas unidades

#-----------------------------------------------------------------------------

  @AT-US06-02
  Scenario: El responsable compara alternativas con cantidades distintas
    Given que una alternativa incluye diez bultos y otra incluye nueve del mismo pedido
    When el responsable las compara
    Then el sistema advierte la diferencia de cantidad y no las presenta como equivalentes
