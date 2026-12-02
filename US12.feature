@US12 @EP01
Feature: Reutilizar mercancías
  Como responsable de importaciones, quiero copiar las mercancías de un pedido anterior para preparar una nueva operación.

  @AT-US12-01
  Scenario: Copia de mercancías
    Given que el pedido H01 contiene dos mercancías
    When el responsable selecciona «Reutilizar mercancías»
    Then el sistema crea un nuevo pedido con ambas mercancías y conserva la referencia H01
  @AT-US12-02
  Scenario: Conservación del original
    Given que el responsable copió las mercancías de H01 a un nuevo pedido
    When modifica una mercancía del nuevo pedido
    Then el sistema conserva sin cambios los datos de H01

