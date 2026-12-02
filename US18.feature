@US18 @EP04
Feature: Acceso autorizado al plan
  Como coordinador logístico,
  quiero que únicamente los usuarios autorizados accedan al plan
  para proteger la información de carga.

#-----------------------------------------------------------------------------

  @AT-US18-01
  Scenario: El coordinador autorizado abre el plan
    Given un coordinador autorizado para P01 V2
    When solicita abrir el plan
    Then puede consultar la versión y las restricciones

#-----------------------------------------------------------------------------

  @AT-US18-02
  Scenario: Un usuario sin permiso intenta abrir el plan desde el enlace
    Given un usuario sin permiso para P01
    When solicita abrir el plan por su enlace
    Then el sistema deniega el acceso sin mostrar información del pedido
