# language: es
@US17 @EP01
Característica: Integridad al importar
  Como responsable de importaciones, quiero que los datos válidos se conserven ante errores de importación para evitar alteraciones del pedido.

  @AT-US17-01
  Escenario: Conservación de datos
    Dado un pedido con B01 de 100 kg y una plantilla con una fila de peso no numérico
    Cuando se importa la plantilla
    Entonces B01 conserva sus datos y la fila inválida no modifica el pedido
  @AT-US17-02
  Escenario: Importación repetida
    Dado un pedido que ya contiene B01
    Cuando se importa otra fila con el código B01
    Entonces se identifica el duplicado y no se sobrescribe B01 sin confirmación
