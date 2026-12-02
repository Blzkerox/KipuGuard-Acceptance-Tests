@US19 @EP04
Feature: Legibilidad del resumen móvil
  Como coordinador logístico,
  quiero consultar el resumen móvil sin desplazamiento horizontal
  para revisar el plan durante la operación.

#-----------------------------------------------------------------------------

  @AT-US19-01
  Scenario: El coordinador abre el resumen en una pantalla de 360 píxeles
    Given un dispositivo con ancho de vista de 360 píxeles
    When se abre el resumen de P01 V2
    Then la versión, restricciones y observaciones son legibles sin desplazamiento horizontal

#-----------------------------------------------------------------------------

  @AT-US19-02
  Scenario: El coordinador abre el resumen con una observación extensa
    Given un ancho de vista de 360 píxeles y una observación extensa
    When se abre el resumen
    Then el texto se ajusta al ancho sin ocultar los controles de consulta
