@US02 @EP01
Feature: Seleccionar contenedor
  Como responsable de importaciones,
  quiero seleccionar un contenedor
  para establecer los límites de la carga.

#-----------------------------------------------------------------------------

  @AT-US02-01
  Scenario: El responsable selecciona un contenedor con ficha completa
    Given que el contenedor tiene dimensiones interiores y capacidad máxima registradas
    When el responsable lo selecciona
    Then el sistema lo vincula al pedido y muestra sus límites con sus unidades

#-----------------------------------------------------------------------------

  @AT-US02-02
  Scenario: El responsable intenta usar un contenedor sin capacidad registrada
    Given que el contenedor no tiene capacidad máxima registrada
    When el responsable intenta utilizarlo para generar una distribución
    Then el sistema identifica el dato faltante e impide continuar con esa ficha
