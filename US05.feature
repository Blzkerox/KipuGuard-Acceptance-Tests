@US05 @EP02
Feature: Visualizar distribución
  Como responsable de importaciones,
  quiero visualizar la distribución propuesta
  para revisar la ubicación de cada mercancía.

#-----------------------------------------------------------------------------

  @AT-US05-01
  Scenario: El responsable abre el visor de una distribución
    Given que el plan contiene mercancías con posiciones y dimensiones registradas
    When el responsable abre el visor
    Then el sistema muestra cada mercancía con el mismo identificador, posición y dimensiones del plan seleccionado

#-----------------------------------------------------------------------------

  @AT-US05-02
  Scenario: El responsable abre el visor de un pedido sin distribución
    Given que el pedido no tiene una distribución generada
    When el responsable abre el visor
    Then el sistema muestra «Primero debe generar una distribución»
