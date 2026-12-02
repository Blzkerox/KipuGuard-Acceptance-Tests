# language: es
@US01 @EP01
Característica: Registrar mercancías
  Como responsable de importaciones, quiero registrar las características de las mercancías para preparar un pedido de carga.

  @AT-US01-01
  Escenario: Registro válido
    Dado que el responsable completa la identificación, dimensiones, peso, cantidad y condición de apilamiento con datos válidos
      | código | largo_m | ancho_m | alto_m | peso_kg | cantidad | apilable |
      | B01 | 1 | 1 | 1 | 100 | 2 | no |
    Cuando selecciona «Guardar»
    Entonces el sistema registra la mercancía y la muestra en el pedido
  @AT-US01-02
  Escenario: Peso inválido
    Dado que el responsable ingresa un peso de 0 kg
    Cuando selecciona «Guardar»
    Entonces el sistema rechaza el registro y muestra «El peso debe ser mayor que cero»
  @AT-US01-03
  Escenario: Campo obligatorio vacío
    Dado que el responsable deja vacío el alto de la mercancía
    Cuando selecciona «Guardar»
    Entonces el sistema identifica el campo faltante e impide guardar el registro
