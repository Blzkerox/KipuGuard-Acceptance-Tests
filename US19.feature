# language: es
@US19 @EP04
Característica: Legibilidad del resumen móvil
  Como coordinador logístico, quiero consultar el resumen móvil sin desplazamiento horizontal para revisar el plan durante la operación.

  @AT-US19-01
  Escenario: Vista de 360 píxeles
    Dado un dispositivo con ancho de vista de 360 píxeles
    Cuando se abre el resumen de P01 V2
    Entonces la versión, restricciones y observaciones son legibles sin desplazamiento horizontal
  @AT-US19-02
  Escenario: Control de desbordamiento
    Dado un ancho de vista de 360 píxeles y una observación extensa
    Cuando se abre el resumen
    Entonces el texto se ajusta al ancho sin ocultar los controles de consulta
