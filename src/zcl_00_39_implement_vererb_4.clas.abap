CLASS zcl_00_39_implement_vererb_4 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_39_IMPLEMENT_VERERB_4 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA fahrzeug TYPE REF TO lcl_fahrzeuge.
  DATA lkw       TYPE REF TO lcl_lkw.
  DATA bus       TYPE REF TO lcl_bus.
  DATA fahrzeuge TYPE TABLE OF REF TO lcl_fahrzeuge.      " Tabelle erstellt

*
*" implizit upcast bei der Zuweisung eines NEW Ausdrucks
*
*  fahrzeug = NEW lcl_lkw(  i_hersteller = 'Mercedes Benz'
*                            i_typ = 'Actros L'
*                            i_ps = 450
*                            i_ladung = 45000 ).
*
*  lkw ?= fahrzeug.
*  lkw->get_attributes(  ).
*
* APPEND fahrzeug to fahrzeuge.         " Fahrzeuge in die Standard Tabelle mit aufnehmen
*
*  Fahrzeug = NEW lcl_bus( i_hersteller = 'TEMSA'
*               i_typ        = 'MD9'
*               i_ps         = 337
*               i_sitze      = 40 ).
*
* APPEND fahrzeug to fahrzeuge.         " Fahrzeuge in die Standard Tabelle mit aufnehmen
*
* loop AT fahrzeuge INTO fahrzeug.
* out->write( fahrzeug->get_attributes(  ) ).
* ENDLOOP.
*
* bus ?= Fahrzeug.
* bus->get_attributes(  ).



**  fahrzeuge = NEW #( ).      " Geht bei eineer Abstracten klasse nicht



  lkw = NEW #( i_hersteller = 'MAN'
               i_typ        = 'TGX'
               i_ps         = 400
               i_ladung     = 40000 ).

 out->write( 'Ausgabe mit Objektreferenz LKW,' ).
 out->write(  lkw->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).

  bus = NEW #( i_hersteller = 'TEMSA'
               i_typ        = 'MD9'
               i_ps         = 337
               i_sitze      = 40 ).

 out->write( 'Ausgabe mit Objektreferenz BUS,' ).
 out->write(  bus->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).


 fahrzeug = bus.     " Upcast

 out->write( 'Ausgabe mit Objektreferenz Oberklasse nach dem Upcast BUS,' ).
 out->write(  fahrzeug->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).

 APPEND fahrzeug to fahrzeuge.         " Fahrzeuge in die Standard Tabelle mit aufnehmen



 fahrzeug = lkw.     " Upcast

 out->write( 'Ausgabe mit Objektreferenz Oberklasse nach dem Upcast LKW,' ).
 out->write(  fahrzeug->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).

 APPEND fahrzeug to fahrzeuge.         " Fahrzeuge in die Standard Tabelle mit aufnehmen


*  lkw = NEW #( i_hersteller = 'Merceds-Benz'
*               i_typ        = 'Actros L'
*               i_ps         = 450
*               i_ladung     = 45000 ).
*
* out->write( |{ 'Ausgabe mit Objektreferenz LKW'(anm) } | ).
* out->write(  lkw->get_attributes(  ) ).
* out->write( '---------------------------------------------------------------------------------' ).

 clear fahrzeug.

" implizit upcast bei der Zuweisung eines NEW Ausdrucks

*  fahrzeug = NEW lcl_lkw(  i_hersteller = 'Mercedes Benz'
*                            i_typ = 'Actros L'
*                            i_ps = 450
*                            i_ladung = 45000 ).
*
*   APPEND fahrzeug to fahrzeuge.

*   out->write( 'Ausgabe mit Objektreferenz Oberklasse nach Impliziten Cast,' ).
* out->write(  fahrzeug->get_attributes(  ) ).
* out->write( '---------------------------------------------------------------------------------' ).

* Ausgabe ohne Kenntnis des dynamischen Typs (Unterklasse)

loop AT fahrzeuge INTO fahrzeug.
out->write( fahrzeug->get_attributes(  ) ).
ENDLOOP.

clear fahrzeug.

* Analyse des Dynamischen Typs und des Downcasts

LOOP AT fahrzeuge INTO fahrzeug.

IF fahrzeug IS INSTANCE OF lcl_bus.
     bus = CAST #( fahrzeug ).             " Hier ein Downcast
ENDIF.

 out->write( 'Ausgabe mit Downcast,' ).
 out->write(  bus->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).


IF fahrzeug IS INSTANCE OF lcl_lkw.
     DATA(ladung) = CAST lcl_lkw(  fahrzeug ).             " Hier wird die Variable zugewiesen, aber nie verwendet
ENDIF.                                                     " Downcast


ENDLOOP.

out->write( fahrzeug->get_attributes(  ) ).



   ENDMETHOD.
ENDCLASS.
