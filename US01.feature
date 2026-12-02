@US01 @EP01
Feature: Registrar mercancías
  Como responsable de importaciones, quiero registrar las características de las mercancías para preparar un pedido de carga.

  @AT-US01-01
  Scenario: Registro válido
    Given que el responsable completa la identificación, dimensiones, peso, cantidad y condición de apilamiento con datos válidos
      | código | largo_m | ancho_m | alto_m | peso_kg | cantidad | apilable |
      | B01 | 1 | 1 | 1 | 100 | 2 | no |
    When selecciona «Guardar»
    Then el sistema registra la mercancía y la muestra en el pedido
  @AT-US01-02
  Scenario: Peso inválido
    Given que el responsable ingresa un peso de 0 kg
    When selecciona «Guardar»
    Then el sistema rechaza el registro y muestra «El peso debe ser mayor que cero»
  @AT-US01-03
  Scenario: Campo obligatorio vacío
    Given que el responsable deja vacío el alto de la mercancía
    When selecciona «Guardar»
    Then el sistema identifica el campo faltante e impide guardar el registro

