# language: es
@US15 @EP04
Característica: Registrar observaciones desde el móvil
  Como coordinador logístico, quiero registrar observaciones desde el móvil para comunicar hallazgos durante la operación.

  @AT-US15-01
  Escenario: Registro desde el móvil
    Dado que el coordinador consulta P01 V2 desde un móvil conectado
    Cuando guarda «Revisar embalaje de B01»
    Entonces el sistema registra una sola observación en P01 V2 y la muestra también en la plataforma web
  @AT-US15-02
  Escenario: Envío sin conexión
    Dado que el móvil no tiene conexión
    Cuando el coordinador intenta enviar una observación
    Entonces el sistema informa que no pudo guardarla y no confirma el envío
