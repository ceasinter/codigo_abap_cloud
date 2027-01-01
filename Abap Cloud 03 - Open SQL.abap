CLASS zcl_ceas_opensql DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ceas_opensql IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT FROM sflight
    FIELDS carrid, connid, fldate, price
    INTO TABLE @DATA(lt_vuelos)
    UP TO 10 ROWS.

    IF lt_vuelos IS NOT INITIAL.
      out->write( lt_vuelos ).
      LOOP AT lt_vuelos ASSIGNING FIELD-SYMBOL(<fs_vuelo>).
        out->write( |{ <fs_vuelo>-carrid } { <fs_vuelo>-connid } { <fs_vuelo>-fldate } { <fs_vuelo>-price }| ).

      ENDLOOP.
    ELSE.
      out->write( 'No existen vuelos registrados' ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.