CLASS zcl_00_13_typkonv_impli_erzw DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_13_TYPKONV_IMPLI_ERZW IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA var TYPE c LENGTH 10.

*  lcl_class=>do_somthing( var ).  " Fehler: var hat den Typ c und ist Inkompatibel mit dem Parameter

   lcl_class=>do_somthing( i_string = conv #( var ) ).


  ENDMETHOD.
ENDCLASS.
