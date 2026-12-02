CLASS zcl_00_29_itab_comprehen_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_29_ITAB_COMPREHEN_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    TYPES: BEGIN OF st_connection,
*             carrier_id             TYPE /dmo/carrier_id,
*             connection_id          TYPE /dmo/connection_id,
*             departure_airport      TYPE /dmo/airport_from_id,
*             departure_airport_name TYPE /dmo/airport_name,
*           END OF st_connection.
*
*    TYPES tt_connections TYPE STANDARD TABLE OF st_connection
*                         WITH NON-UNIQUE KEY carrier_id connection_id.
*
*    DATA connections TYPE TABLE OF /dmo/connection.
*    DATA airports    TYPE TABLE OF /dmo/airport.
*    DATA result_table TYPE tt_connections.
*
*    SELECT FROM /dmo/airport
*        FIELDS *
*        INTO TABLE @airports.
*
*    SELECT FROM /dmo/connection
*       FIELDS *
*       INTO TABLE @connections.
*
*
*     out->write( 'Connection TABLE' ).
*     out->write( '------------------------' ).
*     out->write( connections ).
*     out->write( ' ' ).
*
*     out->write( 'Airports TABLE' ).
*     out->write( '------------------------' ).
*     out->write( airports ).
*     out->write( ' ' ).

*     result_table = CORRESPONDING #( connections ).  " Beispiel Corresponding zuerst

*    result_table = VALUE #( FOR connection IN connections
*                          ( carrier_id = connection-carrier_id
*                            connection_id = connection-connection_id
*                            departure_airport = connection-airport_from_id
*                            departure_airport_name = airports[ airport_id = connection-airport_from_id ]-name ) ).


* Syntax wie wir Sie kennengelernt haben.
* Gerade bei Table Comprehensions haben viele zunächst Respekt.
* Es ist eigentlich keine "neue Syntax" , sondern eine verkürzte LOOP.


*     LOOP AT connections INTO DATA(line).
*
*     APPEND VALUE #(
*          carrier_id = line-carrier_id
*          connection_id = line-connection_id
*          departure_airport = line-airport_from_id
*          departure_airport_name = airports[ airport_id = line-airport_from_id ]-name )
*
*      TO result_table.
*
*     ENDLOOP.


*     out->write( 'Result TABLE' ).
*     out->write( '------------------------' ).
*     out->write( result_table ).
*     out->write( ' ' ).

** Zusammenfassung von Tabelleninhalten

   TYPES: Begin of st_results,
          occupied TYPE /dmo/plane_seats_occupied,
          maximum  TYPE /dmo/plane_seats_max,
          END OF st_results.

   TYPES: Begin of st_results_with_avg,
          occupied TYPE /dmo/plane_seats_occupied,
          maximum  TYPE /dmo/plane_seats_max,
          average TYPE p LENGTH 16 DECIMALS 2,
          END OF st_results_with_avg.

   DATA flights TYPE TABLE OF /dmo/flight.

        SELECT FROM /dmo/flight
             FIELDS *
            INTO TABLE @flights.

   DATA sum TYPE i.

** So würde es mit einer LOOP Schleife aussehen

*   LOOP AT flights INTO DATA(line).
*
*   sum = sum + line-seats_occupied.
*
*   ENDLOOP.
*
*   out->write( sum ).

** Besser aber der Reduce

   sum = REDUCE #( INIT total = 0
                   FOR line IN flights
                   NEXT total += line-seats_occupied ).


out->write( 'Ergebnis ist ein scalarer Typ' ).
     out->write( '------------------------' ).
     out->write( sum ).
     out->write( ' ' ).


* Reduzierung mit einer Struktur als Ergebnis

   DATA(results) = reduce st_results( init totals TYPE st_results
                   FOR line in flights
                   next totals-occupied += line-seats_occupied
                        totals-maximum  += line-seats_max  ).


out->write( 'Ergebnis ist eine Struktur' ).
     out->write( '------------------------' ).
     out->write( results ).
     out->write( ' ' ).



    DATA(results_with_avg) = reduce st_results_with_avg( init totals_avg TYPE st_results_with_avg count = 1
                             FOR line in flights
                             next totals_avg-occupied += line-seats_occupied
                                  totals_avg-maximum  += line-seats_max
                                  totals_avg-average   = totals_avg-occupied / count
                                  count += 1 ).

out->write( 'Ergebnis ist eine Struktur. Der Durchschnitt wird mithilfe einer lokalen Variablen berechnet' ).
     out->write( '------------------------' ).
     out->write( results_with_avg ).
     out->write( ' ' ).











  ENDMETHOD.
ENDCLASS.
