@US08 @EP04
Feature: Consultar recomendaciones
  Como responsable de importaciones,
  quiero consultar recomendaciones justificadas
  para apoyar la selección de una alternativa de carga.

#-----------------------------------------------------------------------------

  @AT-US08-01
  Scenario: El responsable consulta qué alternativa cuesta menos
    Given que dos alternativas viables del mismo alcance cuestan USD 600 y USD 650 y el criterio seleccionado es menor costo
    When el responsable solicita una recomendación
    Then el sistema recomienda la alternativa de USD 600 y muestra la diferencia de USD 50

#-----------------------------------------------------------------------------

  @AT-US08-02
  Scenario: El responsable pide una recomendación con una tarifa pendiente
    Given que una alternativa tiene una tarifa pendiente
    When el responsable solicita una recomendación por menor costo
    Then el sistema identifica la tarifa faltante y no declara una alternativa como la de menor costo definitivo
