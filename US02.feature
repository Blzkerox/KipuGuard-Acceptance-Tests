# language: es
@US02 @EP01
Característica: Seleccionar contenedor
  Como responsable de importaciones, quiero seleccionar un contenedor para establecer los límites de la carga.

  @AT-US02-01
  Escenario: Selección válida
    Dado que el contenedor tiene dimensiones interiores y capacidad máxima registradas
    Cuando el responsable lo selecciona
    Entonces el sistema lo vincula al pedido y muestra sus límites con sus unidades
  @AT-US02-02
  Escenario: Ficha incompleta
    Dado que el contenedor no tiene capacidad máxima registrada
    Cuando el responsable intenta utilizarlo para generar una distribución
    Entonces el sistema identifica el dato faltante e impide continuar con esa ficha
