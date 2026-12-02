*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_fahrzeuge definition ABSTRACT.

  public section.


   TYPES: Begin OF fs_attribute,                              " Lokale Struktur erstellt
          fahrzeugdaten TYPE string,
          wert TYPE string,
          END OF fs_attribute.

   TYPES ft_attribute TYPE SORTED TABLE OF fs_attribute       " Lokale ITAB erstellt
                      WITH UNIQUE KEY fahrzeugdaten.

   METHODS constructor                                        " Constructor Methode erstellt
     IMPORTING
       i_hersteller TYPE string
       i_typ TYPE string
       i_ps  TYPE i.

    METHODS get_attributes RETURNING VALUE(rt_attribute) TYPE ft_attribute.


  protected section.

    DATA hersteller TYPE string.
    DATA typ        TYPE string.
    DATA ps         TYPE i.

  private section.


endclass.

class lcl_fahrzeuge implementation.

  method constructor.

    me->hersteller = i_hersteller.
    me->typ = i_typ.
    me->ps  = i_ps.

  endmethod.

  method get_attributes.

     rt_attribute = value #( ( fahrzeugdaten = 'Hersteller'   wert = hersteller )
                             ( fahrzeugdaten = 'Typ'          wert = typ        )
                             ( fahrzeugdaten = 'PS'           wert = ps         ) ).

  endmethod.


endclass.

class lcl_lkw DEFINITION INHERITING FROM lcl_fahrzeuge FINAL.    " LKW erbt alles aus der Oberklasse

  PUBLIC SECTION.

    METHODS constructor                                   " Neuer Constructor für Unterklasse mit neuem Attribut
      IMPORTING
        i_hersteller TYPE string
        i_typ TYPE string
        i_ps TYPE i
        i_ladung TYPE p.


     METHODS get_attributes REDEFINITION.                 " Methode Redefinieren




  PRIVATE SECTION.

    DATA ladung TYPE p DECIMALS 2.                        " Neue Eigenschaft des LKW / Ladung


endclass.

class lcl_lkw IMPLEMENTATION.

  METHOD constructor.

    super->constructor( i_hersteller = i_hersteller i_typ = i_typ i_ps = i_ps ).   " Mit Super-> auf oberklasse

    me->ladung = i_ladung.

  ENDMETHOD.


  METHOD get_attributes.

* 1 Option Redefinition verwendet geschützen Attribute der Oberklasse

    rt_attribute = value #( ( fahrzeugdaten = 'Hersteller'   wert = hersteller )
                            ( fahrzeugdaten = 'Typ'          wert = typ        )
                            ( fahrzeugdaten = 'PS'           wert = ps         )
                            ( fahrzeugdaten = 'Ladung'       wert = ladung     ) ).

  ENDMETHOD.



endclass.

class lcl_bus definition INHERITING FROM lcl_fahrzeuge.

  public section.


    METHODS constructor
      IMPORTING
        i_hersteller TYPE string
        i_typ TYPE string
        i_ps TYPE i
        i_sitze TYPE i.


    METHODS get_attributes REDEFINITION.


  protected section.

  private section.

   DATA sitze TYPE i.

endclass.

class lcl_bus implementation.

  method constructor.

    super->constructor( i_hersteller = i_hersteller i_typ = i_typ i_ps = i_ps ).

    me->hersteller = i_hersteller.
    me->typ = i_typ.
    me->ps = i_ps.

    me->sitze = i_sitze.

  endmethod.

  method get_attributes.

* 2 Option: Die Neudefinition verwendet den Aufruf der Implementierung der Oberklasse

   rt_attribute = super->get_attributes(  ).

   rt_attribute = VALUE #( BASE rt_attribute
                         ( fahrzeugdaten = 'Sitzplätze'  wert = sitze ) ).


  endmethod.


endclass.










