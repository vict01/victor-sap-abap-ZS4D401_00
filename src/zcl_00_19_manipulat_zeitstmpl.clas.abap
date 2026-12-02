CLASS zcl_00_19_manipulat_zeitstmpl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_19_MANIPULAT_ZEITSTMPL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Abbildung 53

    DATA var_utc TYPE utclong.

    var_utc = utclong_current(  ).

    out->write( var_utc ).

* Abbildung  Manipuilation von Zeitstempeln

    var_utc = utclong_add( val = var_utc days = 1 hours = +1 ).

    out->write( var_utc ).








  ENDMETHOD.
ENDCLASS.
