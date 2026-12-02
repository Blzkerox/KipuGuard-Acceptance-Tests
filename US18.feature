# language: es
@US18 @EP04
Característica: Acceso autorizado al plan
  Como coordinador logístico, quiero que únicamente los usuarios autorizados accedan al plan para proteger la información de carga.

  @AT-US18-01
  Escenario: Acceso autorizado
    Dado un coordinador autorizado para P01 V2
    Cuando solicita abrir el plan
    Entonces puede consultar la versión y las restricciones
  @AT-US18-02
  Escenario: Acceso denegado
    Dado un usuario sin permiso para P01
    Cuando solicita abrir el plan por su enlace
    Entonces el sistema deniega el acceso sin mostrar información del pedido
