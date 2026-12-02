CLASS zcl_00_21_textsymbole DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_21_TEXTSYMBOLE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  out->write( 'Employee' ).     " Textliteral keine Anderungen möglich
  out->write( text-001 ).       " mit strg + 1 kann auch der text geladen wrden
  out->write( cl_abap_context_info=>get_system_date(  ) ).
  out->write( 'Manager'(mng) ). " Übersichtlicher







  ENDMETHOD.
ENDCLASS.
