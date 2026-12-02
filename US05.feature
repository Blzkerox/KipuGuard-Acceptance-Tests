# language: es
@US05 @EP02
Característica: Visualizar distribución
  Como responsable de importaciones, quiero visualizar la distribución propuesta para revisar la ubicación de cada mercancía.

  @AT-US05-01
  Escenario: Visualización del plan
    Dado que el plan contiene mercancías con posiciones y dimensiones registradas
    Cuando el responsable abre el visor
    Entonces el sistema muestra cada mercancía con el mismo identificador, posición y dimensiones del plan seleccionado
  @AT-US05-02
  Escenario: Pedido sin distribución
    Dado que el pedido no tiene una distribución generada
    Cuando el responsable abre el visor
    Entonces el sistema muestra «Primero debe generar una distribución»
