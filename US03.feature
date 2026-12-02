@US03 @EP02
Feature: Detectar incompatibilidades de carga
  Como coordinador logístico,
  quiero identificar restricciones incumplidas
  para corregir incompatibilidades de la carga.

#-----------------------------------------------------------------------------

  @AT-US03-01
  Scenario: El coordinador detecta que la carga supera el peso permitido
    Given un pedido con una carga de 1050 kg y un contenedor que admite 1000 kg
    When el coordinador hace clic en "Evaluar carga"
    Then el sistema muestra un exceso de 50 kg

#-----------------------------------------------------------------------------

  @AT-US03-02
  Scenario: El coordinador detecta que el bulto supera el largo del contenedor
    Given un contenedor con 6 m de largo interior
    And un bulto rígido de 6,2 m de largo con el giro deshabilitado
    When el coordinador hace clic en "Evaluar carga"
    Then el sistema identifica el bulto incompatible
    And muestra un exceso de longitud de 0,2 m

#-----------------------------------------------------------------------------

  @AT-US03-03
  Scenario: El coordinador revisa un pedido con un peso pendiente
    Given un pedido con una mercancía sin peso registrado
    When el coordinador hace clic en "Evaluar carga"
    Then el sistema identifica la mercancía y el peso pendiente
    And la compatibilidad de la carga queda sin confirmar
