@US09 @EP02
Feature: Registrar observaciones
  Como coordinador logístico, quiero registrar observaciones sobre una versión del plan para comunicar las correcciones necesarias.

  @AT-US09-01
  Scenario: Observación guardada
    Given que el coordinador consulta el plan P01 V1
    When guarda «Confirmar peso de B01»
    Then el sistema conserva el texto, autor, fecha, versión y estado «Pendiente»
  @AT-US09-02
  Scenario: Observación vacía
    Given que el campo de observación está vacío
    When el coordinador selecciona «Guardar»
    Then el sistema muestra «Ingrese una observación» y no crea el registro

