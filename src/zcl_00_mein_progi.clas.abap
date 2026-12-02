CLASS zcl_00_mein_progi DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_MEIN_PROGI IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA bus TYPE REF TO zcl_00_bus.

  bus = NEW #( i_hersteller = 'TEMSA'
               i_typ        = 'MD9'
               i_ps         = 337
               i_sitze      = 40 ).


   out->write( 'Ausgabe mit Objektreferenz BUS' ).
   out->write( bus->get_attributes(  ) ).
   out->write( '----------------------------------------------' ).

  ENDMETHOD.
ENDCLASS.
