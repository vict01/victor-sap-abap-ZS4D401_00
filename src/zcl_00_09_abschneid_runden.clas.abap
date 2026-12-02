CLASS zcl_00_09_abschneid_runden DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_09_ABSCHNEID_RUNDEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Abschneiden und Runden

    DATA var_string TYPE string.
    DATA var_char TYPE c LENGTH 3.
    DATA var_pack TYPE p LENGTH 3 DECIMALS 2.


    var_string = 'Breidenbach'.
    var_char = var_string.

    out->write( var_char ).        " Hier kommt bur BRE inhalt wir abgeschnitten

    var_pack = 1 / 4.

    out->write( var_pack ).

    var_pack = 1 / 8.

    out->write( var_pack ).      " 0.125 wenn Decimals auf 3 Nachkommastellen




  ENDMETHOD.
ENDCLASS.
