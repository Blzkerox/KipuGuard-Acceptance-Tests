@US10 @EP04
Feature: Consultar el plan desde el móvil
  Como coordinador logístico,
  quiero consultar el plan vigente desde el móvil
  para revisar la información durante la operación.

#-----------------------------------------------------------------------------

  @AT-US10-01
  Scenario: El coordinador abre el plan vigente desde el móvil
    Given que P01 tiene la versión vigente V2 y el móvil está conectado
    When el coordinador abre el resumen del plan
    Then el sistema muestra V2 con las mismas restricciones y observaciones de la plataforma web

#-----------------------------------------------------------------------------

  @AT-US10-02
  Scenario: El coordinador consulta las restricciones desde el móvil
    Given que el coordinador tiene abierto el resumen móvil
    When consulta las restricciones
    Then el sistema las muestra sin exigir la apertura del visor tridimensional
