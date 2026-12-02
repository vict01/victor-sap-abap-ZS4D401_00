CLASS zcl_00_12_typkonv_erzwingen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_12_TYPKONV_ERZWINGEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Kovertierung des Erzwungwnwn Typs
* Result1 hat den Typ c
* und wird unformatiert in der Koncole angezeigt

  DATA(result1) = '20161106'.

  out->write( result1 ).      " Result ist vom Literalen Typ (TYP( C )

* reault muss vom Typ D sein
* und wird mit Datumsformatierung in der Konsile angezeit

  DATA(result2) = CONV d( '20161106' ).

  out->write( result2 ).      " Result2 hat den Typ der Konvertierung





  ENDMETHOD.
ENDCLASS.
