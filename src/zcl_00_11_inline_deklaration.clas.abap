CLASS zcl_00_11_inline_deklaration DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_11_INLINE_DEKLARATION IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Fallstricke bei Inline Deklaration

  DATA(result) = 1 / 8.

  out->write( |1 / 8 = { result }| ).      " Result ist vom Typ I Ergebnis ganze Zahl

  DATA(result2) = 5 / 10.

  out->write( |5 / 10 = { result2 }| ).      " Result ist vom Typ I Ergebnis wir gerundet





  ENDMETHOD.
ENDCLASS.
