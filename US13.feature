# language: es
@US13 @EP02
Característica: Actualizar observaciones
  Como coordinador logístico, quiero actualizar el estado de las observaciones para identificar las correcciones pendientes del plan.

  @AT-US13-01
  Escenario: Observación resuelta
    Dado que una observación está pendiente y el coordinador ha comprobado su corrección
    Cuando la marca como resuelta
    Entonces el sistema guarda el estado «Resuelta», el responsable y la fecha de actualización
  @AT-US13-02
  Escenario: Consulta de pendientes
    Dado que el plan tiene una observación pendiente y otra resuelta
    Cuando el coordinador consulta el resumen
    Entonces el sistema muestra una observación en cada estado
