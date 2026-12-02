@US07 @EP03
Feature: Consultar costos estimados
  Como responsable de importaciones,
  quiero consultar los costos estimados de una alternativa
  para evaluar su impacto económico.

#-----------------------------------------------------------------------------

  @AT-US07-01
  Scenario: El responsable consulta el costo con todas las tarifas
    Given que el flete cuesta USD 500, un servicio cuesta S/ 380 y el tipo de cambio registrado es S/ 3,80 por USD
      | concepto | monto | moneda |
      | flete | 500 | USD |
      | servicio | 380 | PEN |
    When el responsable solicita la estimación en dólares
    Then el sistema muestra USD 600 con el detalle de los conceptos y el tipo de cambio utilizado

#-----------------------------------------------------------------------------

  @AT-US07-02
  Scenario: El responsable consulta el costo con una tarifa pendiente
    Given que el flete cuesta USD 500 y la manipulación no tiene tarifa registrada
    When el responsable solicita la estimación
    Then el sistema muestra USD 500 como subtotal parcial e identifica la tarifa pendiente
