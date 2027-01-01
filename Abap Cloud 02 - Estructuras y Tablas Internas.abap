CLASS zcl_ceas_estructuras DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ceas_estructuras IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    " 1. Definimos el molde de una fila (Estructura)

    CONSTANTS lc_moneda TYPE ch3 VALUE 'USD'.

    TYPES: BEGIN OF ty_producto,
             id     TYPE i,
             nombre TYPE string,
             precio TYPE i,
             moneda TYPE ch3,
           END OF ty_producto,

           " 2. Definimos el molde de la tabla completa
           tty_productos TYPE STANDARD TABLE OF ty_producto WITH EMPTY KEY.

    " 3. Creamos y llenamos la tabla en una sola instrucción moderna

    DATA(lt_productos) = VALUE tty_productos(
      ( id = 1 nombre = 'Teclado Mecánico' precio = 80 moneda = lc_moneda )
      ( id = 2 nombre = 'Monitor 27"'      precio = 250 moneda = lc_moneda )
      ( id = 3 nombre = 'Mouse Gamer'      precio = 45 moneda = lc_moneda )
    ).

    " ¡En Eclipse ADT puedes imprimir la tabla entera de golpe!
    out->write( lt_productos ).

    " Buscar el producto con id = 2 (usamos VALUE # + OPTIONAL para evitar errores si no existe)
    DATA(ls_buscado) = VALUE #( lt_productos[ id = 3 ] OPTIONAL ).

    IF ls_buscado IS NOT INITIAL.
      out->write( |Encontrado: { ls_buscado-nombre } cuesta { ls_buscado-precio } { lc_moneda }| ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.