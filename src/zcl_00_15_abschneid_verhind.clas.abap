CLASS zcl_00_15_abschneid_verhind DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_15_ABSCHNEID_VERHIND IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Abschneiden und Runden

    DATA var_string TYPE string.
    DATA var_char TYPE c LENGTH 3.
    DATA var_date TYPE d.

    var_string = 'Breidenbach'.
    var_char = var_string.

*    out->write( var_char ).        " Hier kommt bur BRE inhalt wir abgeschnitten

    TRY.

       var_char = EXACT #( var_string ).
       CATCH cx_sy_conversion_error.
    out->write( 'String muss abgeschnitten werden. EXACT hat eine Ausnahme ausgelöst' ).

   ENDTRY.

   var_date = 'KASSALLA'.
     out->write( var_date ).

   TRY.

    var_date = EXACT #( var_string ).
    CATCH cx_sy_conversion_error.
    out->write(  'Kein gültiges Datum' ).

  ENDTRY.

  var_date = '20261131'.
     out->write( var_date ).

  TRY.

    var_date = EXACT #( '20261131' ).
    CATCH cx_sy_conversion_error.
    out->write(  'Kein gültiges Datum' ).

  ENDTRY.




  ENDMETHOD.
ENDCLASS.
