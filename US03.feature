@US03 @EP02
Feature: Detectar incompatibilidades de carga
  Como coordinador logístico,
  quiero identificar restricciones incumplidas
  para corregir incompatibilidades de la carga.

  @AT-US03-01
  Scenario: Exceso de peso
    Given un pedido con una carga de 1050 kg y un contenedor que admite 1000 kg
    When el coordinador selecciona "Evaluar carga"
    Then el sistema muestra un exceso de 50 kg

  @AT-US03-02
  Scenario: Exceso de longitud
    Given un contenedor con 6 m de largo interior
    And un bulto rígido de 6,2 m de largo con el giro deshabilitado
    When el coordinador selecciona "Evaluar carga"
    Then el sistema identifica el bulto incompatible
    And muestra un exceso de longitud de 0,2 m

  @AT-US03-03
  Scenario: Peso pendiente
    Given un pedido con una mercancía sin peso registrado
    When el coordinador selecciona "Evaluar carga"
    Then el sistema identifica la mercancía y el peso pendiente
    And la compatibilidad de la carga queda sin confirmar
