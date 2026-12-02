# language: es
@US04 @EP02
Característica: Generar una distribución preliminar
  Como responsable de importaciones,
  quiero generar una distribución preliminar
  para evaluar la ubicación de las mercancías en el contenedor.

  @AT-US04-01
  Escenario: Distribución válida
    Dado un contenedor de 6 por 2,4 por 2,4 m que admite 1000 kg
    Y un pedido con estos bultos cúbicos:
      | ID  | Lado (m) | Peso (kg) | Apilable |
      | B01 | 1        | 100       | No       |
      | B02 | 1        | 100       | No       |
    Cuando el responsable selecciona "Generar distribución"
    Entonces el sistema muestra una distribución con ambos bultos sobre el piso
    Y ambos bultos quedan dentro del contenedor y sin solaparse

  @AT-US04-02
  Escenario: Sin distribución completa
    Dado un contenedor de 2 por 1 por 1 m
    Y un pedido con tres bultos cúbicos de 1 m de lado, no apilables
    Y el peso total de los bultos está dentro del límite admitido
    Cuando el responsable selecciona "Generar distribución"
    Entonces el sistema informa que no encontró una distribución para toda la carga