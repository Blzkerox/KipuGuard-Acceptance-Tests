# language: es
@US16 @EP02
Característica: Tiempo de validación de carga
  Como coordinador logístico, quiero recibir la validación de carga en un tiempo adecuado para revisar el pedido sin demoras.

  @AT-US16-01
  Escenario: Validación dentro del límite
    Dado un pedido válido de 100 bultos y una conexión estable
      | bultos | repeticiones | máximo_s | mínimo_conformes |
      | 100 | 10 | 3 | 9 |
    Cuando se ejecutan 10 validaciones consecutivas
    Entonces al menos 9 validaciones finalizan en 3 segundos o menos
  @AT-US16-02
  Escenario: Tiempo excedido
    Dado un conjunto de 10 validaciones de prueba
    Cuando 2 validaciones superan 3 segundos
    Entonces la prueba de rendimiento se considera no conforme
