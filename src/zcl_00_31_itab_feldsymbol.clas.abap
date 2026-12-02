CLASS zcl_00_31_itab_feldsymbol DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_31_ITAB_FELDSYMBOL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


* Struktur erstellen
    TYPES: BEGIN OF st_carrier,
             carrier_id             TYPE /dmo/carrier_id,
             currency_code          TYPE /dmo/carrier-currency_code,
           END OF st_carrier.


* Standard Tabelle auf die Struktur

    DATA carriers TYPE STANDARD TABLE OF st_carrier WITH NON-UNIQUE Key carrier_id.

* Arbeitsbereich oder Workarea erstellen

    DATA carrier LIKE LINE OF carriers.

* Struktue füllen
* 1 Beispiel

         carrier-carrier_id = 'AA'.
         carrier-currency_code = 'USD'.

    APPEND carrier to carriers.

* oder mit Value

    carrier = VALUE #( carrier_id = 'LH'
                       currency_code = 'EUR' ).

    APPEND carrier to carriers.

    carrier = VALUE #( carrier_id = 'JL'
                       currency_code = 'JPY' ).

    APPEND carrier to carriers.

    FIELD-SYMBOLS <carrier> LIKE LINE OF carriers.       " Hier Feldsymbol setzen

    LOOP AT carriers ASSIGNING <carrier>.                " Statt Into Assingnig

    <carrier>-currency_code = 'USD'.

*    MODIFY carriers FROM carrier.          " Mit Modify bekommen alle carrier USD in der Tabelle

    ENDLOOP.

     out->write( '---------------------------------------------------' ).
     out->write( carriers ).




  ENDMETHOD.
ENDCLASS.
