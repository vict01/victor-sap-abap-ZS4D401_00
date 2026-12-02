CLASS zcl_00_29_verarb_itab_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_29_VERARB_ITAB_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

** Abbildung 116

  TYPES tt_flights TYPE STANDARD TABLE OF /dmo/flight
                  WITH NON-UNIQUE KEY carrier_id connection_id flight_date.

  DATA flights TYPE tt_flights.

* Tabelle aus der Datenbank füllen

   SELECT FROM /dmo/flight FIELDS * INTO TABLE @flights.

* Tabelle selbst füllen

* Erste Datensatz

*    flights = VALUE #(  ( client = sy-mandt carrier_id = 'LH' connection_id = '0400' flight_date = '20230201' plane_type_id = '747-400' price = '600' currency_code = 'EUR'  )
*                        ( client = sy-mandt carrier_id = 'LH' connection_id = '0400' flight_date = '20230115' plane_type_id = '747-400' price = '600' currency_code = 'EUR'  )
*                        ( client = sy-mandt carrier_id = 'QF' connection_id = '0006' flight_date = '20230112' plane_type_id = 'A380'    price = '1600' currency_code = 'AUD' )
*                        ( client = sy-mandt carrier_id = 'AA' connection_id = '0017' flight_date = '20230110' plane_type_id = '747-400' price = '600' currency_code = 'USD'  )
*                        ( client = sy-mandt carrier_id = 'UA' connection_id = '0900' flight_date = '20230201' plane_type_id = '777-200' price = '600' currency_code = 'USD'  ) ).


*    sort flights.                                   " Abbildung 117
*    sort flights BY currency_code flight_date.      " Abbildung 118
*    sort flights BY currency_code ASCENDING         " Abbildung 119
*                    flight_date DESCENDING.

    SORT flights BY carrier_id connection_id.
*
DELETE ADJACENT DUPLICATES FROM flights             " Abbildung 120, 121, 122
COMPARING carrier_id connection_id.                  " Abbildung 123


   out->write( flights ).

   ENDMETHOD.
ENDCLASS.
