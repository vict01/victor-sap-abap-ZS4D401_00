CLASS zcl_00_37_implement_vererb_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_37_IMPLEMENT_VERERB_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA fahrzeuge TYPE REF TO lcl_fahrzeuge.
  DATA lkw       TYPE REF TO lcl_lkw.

  lkw = NEW #( i_hersteller = 'MAN'
               i_typ        = 'TGX'
               i_ps         = 400 ).

 out->write( 'Ausgabe mit Objektreferenz LKW, bis hier nur geerbte Methoden aus der Oberklasse' ).
 out->write(  lkw->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).



   ENDMETHOD.
ENDCLASS.
