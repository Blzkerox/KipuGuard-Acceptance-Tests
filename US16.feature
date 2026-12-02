@US16 @EP02
Feature: Tiempo de validación de carga
  Como coordinador logístico,
  quiero recibir la validación de carga en un tiempo adecuado
  para revisar el pedido sin demoras.

#-----------------------------------------------------------------------------

  @AT-US16-01
  Scenario: El equipo mide diez validaciones dentro del límite previsto
    Given un pedido válido de 100 bultos y una conexión estable
      | bultos | repeticiones | máximo_s | mínimo_conformes |
      | 100 | 10 | 3 | 9 |
    When se ejecutan 10 validaciones consecutivas
    Then al menos 9 validaciones finalizan en 3 segundos o menos

#-----------------------------------------------------------------------------

  @AT-US16-02
  Scenario: El equipo detecta dos validaciones que superan el límite
    Given un conjunto de 10 validaciones de prueba
    When 2 validaciones superan 3 segundos
    Then la prueba de rendimiento se considera no conforme
