CLASS zcl_00_41_upcast_downcast_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_41_UPCAST_DOWNCAST_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   DATA tier TYPE REF TO lcl_tier.
   DATA hund TYPE REF TO lcl_hund.
   DATA hund2 TYPE REF TO lcl_hund.
   DATA katze TYPE REF TO lcl_katze.
   DATA tiere TYPE TABLE OF REF TO lcl_tier.

   hund = NEW #(  ).




   "==========================
   " UPCAST
   "==========================

   tier = hund.

   tier->fressen(  ).     " Upcast Tier kann fressen aber nicht bellen, Tier ist nur ein lcl_tier



   "==========================
   "Downcast
   "==========================

   hund2 ?= tier.

   hund2->bellen(  ).     " Downcast Der hund kann bellen

   katze = NEW #(  ).


   tier = katze.

   tier->fressen(  ).

   katze ?= tier.
   katze->schnurren(  ).


   out->write( 'oha' ).







  ENDMETHOD.
ENDCLASS.
