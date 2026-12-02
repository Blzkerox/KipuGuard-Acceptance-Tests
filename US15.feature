@US15 @EP04
Feature: Registrar observaciones desde el móvil
  Como coordinador logístico,
  quiero registrar observaciones desde el móvil
  para comunicar hallazgos durante la operación.

#-----------------------------------------------------------------------------

  @AT-US15-01
  Scenario: El coordinador guarda una observación desde el móvil
    Given que el coordinador consulta P01 V2 desde un móvil conectado
    When guarda «Revisar embalaje de B01»
    Then el sistema registra una sola observación en P01 V2 y la muestra también en la plataforma web

#-----------------------------------------------------------------------------

  @AT-US15-02
  Scenario: El coordinador intenta enviar una observación sin conexión
    Given que el móvil no tiene conexión
    When el coordinador intenta enviar una observación
    Then el sistema informa que no pudo guardarla y no confirma el envío
