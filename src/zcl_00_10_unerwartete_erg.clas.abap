CLASS zcl_00_10_unerwartete_erg DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_10_UNERWARTETE_ERG IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Unerwartete Ergebnisse von Zuordnungen

    DATA var_date TYPE d.
    DATA var_string TYPE string.
    DATA var_int TYPE i.
    DATA var_n TYPE n LENGTH 4.
    DATA var_time TYPE t.


    var_date = cl_abap_context_info=>get_system_date(  ).

    out->write( var_date ).        " Hier kommt das Systemdatum

    var_int = var_date.

    out->write( var_int ).         " 01.01.0001  + 739927 Tage dann kommt der 2026-11-06 bei raus
                                   " Also anzahl der tage seit 01.01.0001

    var_time = cl_abap_context_info=>get_system_time(  ).
    var_int = var_time.            " Anzahl der Sekunden nach Mitternacht

    out->write( var_int ).

    var_string = 'R2D2'.           " 0022 weil ungültige Zeichen werden entfernt
    var_n = var_string.

    out->write( var_n ).

    var_date = 'KASALLAA'.         " Warnung, aber Datum kann üngültige Werte enthalten

    out->write( var_date ).




  ENDMETHOD.
ENDCLASS.
