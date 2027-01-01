CLASS zcl_ceas_poo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

    " Declaramos un método privado que recibe un precio y devuelve el precio con descuento
    METHODS calcular_descuento
      IMPORTING iv_precio           TYPE decfloat34
                iv_porcentaje       TYPE i
      RETURNING VALUE(rv_resultado) TYPE decfloat34.

    METHODS obtener_categoria_vuelo
      IMPORTING iv_precio           TYPE sflight-price
      RETURNING VALUE(rv_categoria) TYPE string.
ENDCLASS.



CLASS zcl_ceas_poo IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA(lv_precio_final) = calcular_descuento( iv_precio     = 500
                                                iv_porcentaje = 20 ).

    DATA(lv_categoria_precio) = obtener_categoria_vuelo( iv_precio = 1500 ).

    out->write( |Precio con descuento: { lv_precio_final }| ).
    out->write( |Tipo de Precio......: { lv_categoria_precio }| ).
  ENDMETHOD.

  METHOD calcular_descuento.
    " El resultado siempre se asigna a la variable definida en RETURNING (rv_resultado)
    rv_resultado = iv_precio - ( iv_precio * iv_porcentaje / 100 ).
  ENDMETHOD.

  METHOD obtener_categoria_vuelo.
    rv_categoria = COND string(
        WHEN iv_precio < 500                THEN 'Vuelo Económico'
        WHEN iv_precio BETWEEN 500 AND 1000 THEN 'Vuelo Ejecutivo'
        ELSE                                     'Primera Clase'
).
  ENDMETHOD.

ENDCLASS.