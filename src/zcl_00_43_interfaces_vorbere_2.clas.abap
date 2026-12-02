CLASS zcl_00_43_interfaces_vorbere_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_43_INTERFACES_VORBERE_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA Partner TYPE REF TO lif_partner.
  DATA rental TYPE REF TO lcl_rental.
  DATA carrier TYPE REF TO lcl_carrier.

  rental = NEW #( iv_name = 'Breidenbach Auto Wunderland' ).

  carrier = NEW #( iv_name = 'Breidenbach BB FLY' ).

  partner = rental.

out->write( 'Autovermietung' ).
out->write( rental->lif_partner~get_name( ) ).
out->write( '---------------' ).

  partner = carrier.

out->write( 'Fluggesellschaft' ).
out->write( partner->get_name(  ) ).
out->write( '---------------' ).




  ENDMETHOD.
ENDCLASS.
