CLASS zcl_00_44_interfaces_alias DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_44_INTERFACES_ALIAS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA Partner TYPE REF TO lif_partner.
  DATA rental TYPE REF TO lcl_rental.
  DATA carrier TYPE REF TO lcl_carrier.
  DATA bahn   TYPE REF TO lcl_bahn.

  rental = NEW #( iv_name = 'Breidenbach Auto Wunderland' ).

  carrier = NEW #( iv_name = 'Breidenbach BB FLY' ).

  bahn = NEW #( iv_name = 'Deutsche Bundesbahn' ).

  partner = rental.

out->write( 'Autovermietung' ).
out->write( partner->get_name( ) ).
out->write( '---------------' ).

  partner = carrier.

out->write( 'Fluggesellschaft' ).
out->write( partner->get_name(  ) ).
out->write( '---------------' ).

  partner = bahn.                                   " Upcast

IF partner IS INSTANCE OF lcl_bahn.
bahn = cast #( partner ).                           " Hier Downcast, zurück zur Bahn


out->write( 'Bahn' ).
out->write( partner->get_name(  ) ).
out->write( '---------------' ).




ENDIF.


  ENDMETHOD.
ENDCLASS.
