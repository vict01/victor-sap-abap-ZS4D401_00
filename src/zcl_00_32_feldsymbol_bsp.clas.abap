CLASS zcl_00_32_feldsymbol_bsp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_32_FELDSYMBOL_BSP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 DATA(flights) = NEW lcl_demo(  ).

 flights->use_work_area(  ).
 flights->use_field_symbol(  ).

 out->write( 'oha' ).






  ENDMETHOD.
ENDCLASS.
