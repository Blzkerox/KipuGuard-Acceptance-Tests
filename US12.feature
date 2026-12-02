# language: es
@US12 @EP01
Característica: Reutilizar mercancías
  Como responsable de importaciones, quiero copiar las mercancías de un pedido anterior para preparar una nueva operación.

  @AT-US12-01
  Escenario: Copia de mercancías
    Dado que el pedido H01 contiene dos mercancías
    Cuando el responsable selecciona «Reutilizar mercancías»
    Entonces el sistema crea un nuevo pedido con ambas mercancías y conserva la referencia H01
  @AT-US12-02
  Escenario: Conservación del original
    Dado que el responsable copió las mercancías de H01 a un nuevo pedido
    Cuando modifica una mercancía del nuevo pedido
    Entonces el sistema conserva sin cambios los datos de H01
