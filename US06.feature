# language: es
@US06 @EP03
Característica: Comparar distribuciones
  Como responsable de importaciones, quiero comparar distribuciones del mismo pedido para seleccionar una alternativa según el aprovechamiento del espacio y las restricciones de carga.

  @AT-US06-01
  Escenario: Comparación equivalente
    Dado que existen dos distribuciones de la misma versión del pedido
    Cuando el responsable las compara
    Entonces el sistema muestra la ocupación, el peso total y las restricciones de cada alternativa en las mismas unidades
  @AT-US06-02
  Escenario: Cantidades diferentes
    Dado que una alternativa incluye diez bultos y otra incluye nueve del mismo pedido
    Cuando el responsable las compara
    Entonces el sistema advierte la diferencia de cantidad y no las presenta como equivalentes
