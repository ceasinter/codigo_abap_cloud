CLASS zcl_ceas_holamundo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ceas_holamundo IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    out->write( '¡Hola Abap Moderno!' ).
    DATA(lv_producto) = 'Laptop'.
    DATA(lv_cantidad) = 20.
    DATA(lt_resumen) = VALUE string_table(
    ( |Producto.....: { lv_producto }| )
    ( |Stock........: { lv_cantidad }| )
  ).
    out->write( lt_resumen ).


    DATA(lv_estado) = COND string(
      WHEN lv_cantidad BETWEEN 1 AND 10 THEN 'Stock Bajo'
      WHEN lv_cantidad > 10 THEN 'Stock Alto'
      ELSE 'Agotado'
    ).

    out->write( lv_estado ).

  ENDMETHOD.
ENDCLASS.