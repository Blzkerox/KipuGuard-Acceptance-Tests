# language: es
@US11 @EP01
Característica: Importar mercancías
  Como responsable de importaciones, quiero importar los datos de las mercancías desde una plantilla para reducir el registro manual.

  @AT-US11-01
  Escenario: Importación válida
    Dado que la plantilla contiene dos mercancías con códigos distintos y datos válidos
    Cuando el responsable la importa
    Entonces el sistema incorpora dos mercancías al pedido y confirma la cantidad importada
  @AT-US11-02
  Escenario: Peso no numérico
    Dado que una fila contiene texto en el campo de peso
    Cuando el responsable importa la plantilla
    Entonces el sistema identifica la fila y rechaza ese registro sin sustituir el peso
