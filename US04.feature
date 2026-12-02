@US04 @EP02
Feature: Generar una distribución preliminar
  Como responsable de importaciones,
  quiero generar una distribución preliminar
  para evaluar la ubicación de las mercancías en el contenedor.

#-----------------------------------------------------------------------------

  @AT-US04-01
  Scenario: El responsable genera una distribución para dos bultos
    Given un contenedor de 6 por 2,4 por 2,4 m que admite 1000 kg
    And un pedido con estos bultos cúbicos:
      | ID  | Lado (m) | Peso (kg) | Apilable |
      | B01 | 1        | 100       | No       |
      | B02 | 1        | 100       | No       |
    When el responsable hace clic en "Generar distribución"
    Then el sistema muestra una distribución con ambos bultos sobre el piso
    And ambos bultos quedan dentro del contenedor y sin solaparse

#-----------------------------------------------------------------------------

  @AT-US04-02
  Scenario: El responsable intenta distribuir tres bultos en el contenedor
    Given un contenedor de 2 por 1 por 1 m
    And un pedido con tres bultos cúbicos de 1 m de lado, no apilables
    And el peso total de los bultos está dentro del límite admitido
    When el responsable hace clic en "Generar distribución"
    Then el sistema informa que no encontró una distribución para toda la carga
