@US01 @EP01
Feature: Registrar mercancías
  Como responsable de importaciones,
  quiero registrar las características de las mercancías
  para preparar un pedido de carga.

#-----------------------------------------------------------------------------

  @AT-US01-01
  Scenario: El responsable registra una mercancía en el pedido
    Given que el responsable tiene abierto el formulario de mercancías
    When ingresa los siguientes datos de la mercancía:
      | Código | Largo (m) | Ancho (m) | Alto (m) | Peso (kg) | Cantidad | Apilable |
      | B01 | 1 | 1 | 1 | 100 | 2 | no |
    And hace clic en «Guardar»
    Then la mercancía B01 aparece en la lista del pedido

#-----------------------------------------------------------------------------

  @AT-US01-02
  Scenario: El responsable intenta guardar una mercancía con peso cero
    Given que el responsable ingresa un peso de 0 kg
    When hace clic en «Guardar»
    Then el sistema rechaza el registro y muestra «El peso debe ser mayor que cero»

#-----------------------------------------------------------------------------

  @AT-US01-03
  Scenario: El responsable intenta guardar sin escribir el alto
    Given que el responsable deja vacío el alto de la mercancía
    When hace clic en «Guardar»
    Then el sistema identifica el campo faltante e impide guardar el registro
