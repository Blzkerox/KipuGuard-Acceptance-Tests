# language: es
@US10 @EP04
Característica: Consultar el plan desde el móvil
  Como coordinador logístico, quiero consultar el plan vigente desde el móvil para revisar la información durante la operación.

  @AT-US10-01
  Escenario: Consulta vigente
    Dado que P01 tiene la versión vigente V2 y el móvil está conectado
    Cuando el coordinador abre el resumen del plan
    Entonces el sistema muestra V2 con las mismas restricciones y observaciones de la plataforma web
  @AT-US10-02
  Escenario: Consulta sin visor tridimensional
    Dado que el coordinador tiene abierto el resumen móvil
    Cuando consulta las restricciones
    Entonces el sistema las muestra sin exigir la apertura del visor tridimensional
