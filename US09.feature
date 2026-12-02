# language: es
@US09 @EP02
Característica: Registrar observaciones
  Como coordinador logístico, quiero registrar observaciones sobre una versión del plan para comunicar las correcciones necesarias.

  @AT-US09-01
  Escenario: Observación guardada
    Dado que el coordinador consulta el plan P01 V1
    Cuando guarda «Confirmar peso de B01»
    Entonces el sistema conserva el texto, autor, fecha, versión y estado «Pendiente»
  @AT-US09-02
  Escenario: Observación vacía
    Dado que el campo de observación está vacío
    Cuando el coordinador selecciona «Guardar»
    Entonces el sistema muestra «Ingrese una observación» y no crea el registro
