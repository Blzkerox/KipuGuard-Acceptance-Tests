@US11 @EP01
Feature: Importar mercancías
  Como responsable de importaciones,
  quiero importar los datos de las mercancías desde una plantilla
  para reducir el registro manual.

#-----------------------------------------------------------------------------

  @AT-US11-01
  Scenario: El responsable importa mercancías desde una plantilla
    Given que la plantilla contiene dos mercancías con códigos distintos y datos válidos
    When el responsable la importa
    Then el sistema incorpora dos mercancías al pedido y confirma la cantidad importada

#-----------------------------------------------------------------------------

  @AT-US11-02
  Scenario: El responsable importa una fila con un peso que no es un número
    Given que una fila contiene texto en el campo de peso
    When el responsable importa la plantilla
    Then el sistema identifica la fila y rechaza ese registro sin sustituir el peso
