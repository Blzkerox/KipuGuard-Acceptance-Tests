# language: es
@US08 @EP04
Característica: Consultar recomendaciones
  Como responsable de importaciones, quiero consultar recomendaciones justificadas para apoyar la selección de una alternativa de carga.

  @AT-US08-01
  Escenario: Recomendación por costo
    Dado que dos alternativas viables del mismo alcance cuestan USD 600 y USD 650 y el criterio seleccionado es menor costo
    Cuando el responsable solicita una recomendación
    Entonces el sistema recomienda la alternativa de USD 600 y muestra la diferencia de USD 50
  @AT-US08-02
  Escenario: Información insuficiente
    Dado que una alternativa tiene una tarifa pendiente
    Cuando el responsable solicita una recomendación por menor costo
    Entonces el sistema identifica la tarifa faltante y no declara una alternativa como la de menor costo definitivo
