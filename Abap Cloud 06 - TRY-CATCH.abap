CLASS zcl_ceas_innerjoin DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

    METHODS obtener_categoria_vuelo
      IMPORTING iv_precio           TYPE sflight-price
      RETURNING VALUE(rv_categoria) TYPE string.

ENDCLASS.



CLASS zcl_ceas_innerjoin IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT FROM sflight AS vuelo
    INNER JOIN scarr AS aero
    ON vuelo~carrid = aero~carrid
    FIELDS vuelo~carrid, aero~carrname, vuelo~connid, vuelo~price
    INTO TABLE @DATA(lt_vuelos)
    UP TO 10 ROWS.

    LOOP AT lt_vuelos ASSIGNING FIELD-SYMBOL(<fs_vuelo>).
      DATA(lv_categoria) = obtener_categoria_vuelo( <fs_vuelo>-price ).
      out->write( |{ <fs_vuelo>-carrname } ({ <fs_vuelo>-carrid }-{ <fs_vuelo>-connid }) -> ${ <fs_vuelo>-price } [{ lv_categoria }]| ).
    ENDLOOP.

    TRY.
        " Intentamos buscar un vuelo que no existe sin usar OPTIONAL
        DATA(ls_vuelo_raro) = lt_vuelos[ carrid = 'ZZ' ].
        out->write( ls_vuelo_raro-carrname ).

      CATCH cx_sy_itab_line_not_found INTO DATA(lx_error).
        " El programa NO se cae; entra aquí y nos da el mensaje técnico del error
        out->write( |Error controlado: { lx_error->get_text( ) }| ).
    ENDTRY.


  ENDMETHOD.

  METHOD obtener_categoria_vuelo.
    rv_categoria = COND string(
        WHEN iv_precio < 500                THEN 'Vuelo Económico'
        WHEN iv_precio BETWEEN 500 AND 1000 THEN 'Vuelo Ejecutivo'
        ELSE                                     'Primera Clase'
).
  ENDMETHOD.

ENDCLASS.