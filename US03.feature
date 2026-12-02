# language: es
@US03 @EP02
Característica: Detectar incompatibilidades de carga
  Como coordinador logístico,
  quiero identificar restricciones incumplidas
  para corregir incompatibilidades de la carga.

  @AT-US03-01
  Escenario: Exceso de peso
    Dado un pedido con una carga de 1050 kg y un contenedor que admite 1000 kg
    Cuando el coordinador selecciona "Evaluar carga"
    Entonces el sistema muestra un exceso de 50 kg

  @AT-US03-02
  Escenario: Exceso de longitud
    Dado un contenedor con 6 m de largo interior
    Y un bulto rígido de 6,2 m de largo con el giro deshabilitado
    Cuando el coordinador selecciona "Evaluar carga"
    Entonces el sistema identifica el bulto incompatible
    Y muestra un exceso de longitud de 0,2 m

  @AT-US03-03
  Escenario: Peso pendiente
    Dado un pedido con una mercancía sin peso registrado
    Cuando el coordinador selecciona "Evaluar carga"
    Entonces el sistema identifica la mercancía y el peso pendiente
    Y la compatibilidad de la carga queda sin confirmar