CLASS zcl_00_33_itab_sort_hash DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_33_ITAB_SORT_HASH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

      DATA(flights) = NEW lcl_flights(  ).

    flights->access_standard(  ).
    flights->access_sorted(  ).
    flights->access_hashed( ).

    out->write( 'Oha'  ).






  ENDMETHOD.
ENDCLASS.
