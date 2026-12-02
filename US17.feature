@US17 @EP01
Feature: Integridad al importar
  Como responsable de importaciones,
  quiero que los datos válidos se conserven ante errores de importación
  para evitar alteraciones del pedido.

#-----------------------------------------------------------------------------

  @AT-US17-01
  Scenario: El responsable importa una plantilla con una fila inválida
    Given un pedido con B01 de 100 kg y una plantilla con una fila de peso no numérico
    When se importa la plantilla
    Then B01 conserva sus datos y la fila inválida no modifica el pedido

#-----------------------------------------------------------------------------

  @AT-US17-02
  Scenario: El responsable importa otra fila con el código B01
    Given un pedido que ya contiene B01
    When se importa otra fila con el código B01
    Then se identifica el duplicado y no se sobrescribe B01 sin confirmación
