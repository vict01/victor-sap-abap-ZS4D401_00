CLASS zcl_00_14_abschne_run_verh DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_14_ABSCHNE_RUN_VERH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Abschneiden und Runden verhindern


    DATA var_pack TYPE p LENGTH 3 DECIMALS 2.


    var_pack = 1 / 8.          " Bekannt ist var_pack hat 2 decimals Ergebnis wir gerundet

    out->write( |1/8 = {  var_pack number = user } | ).  " Number = user ist eine Format option



   TRY.
    var_pack = EXACT #( 1 / 8 ).
            catch cx_sy_conversion_error.
       out->write( |1/8 muss gerundet werden, Exact hat eine Ausnahme ausgelöst| ).
   ENDTRY.






  ENDMETHOD.
ENDCLASS.
