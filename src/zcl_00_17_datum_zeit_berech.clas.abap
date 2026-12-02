CLASS zcl_00_17_datum_zeit_berech DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_17_DATUM_ZEIT_BERECH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Datums und Zeittypen

    DATA var_date1 TYPE d.
    DATA var_date2 TYPE d.
    DATA days_between TYPE i.

    var_date1 = '20261109'.
    var_date2 = '20261223'.

    days_between = var_date2 - var_date1.

*    var_date = cl_abap_context_info=>get_system_date(  ).
*    var_time = cl_abap_context_info=>get_system_time(  ).
*    var_time_zone = cl_abap_context_info=>get_user_time_zone( ).

   out->write( days_between ).






  ENDMETHOD.
ENDCLASS.
