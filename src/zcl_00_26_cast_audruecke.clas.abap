CLASS zcl_00_26_cast_audruecke DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_26_CAST_AUDRUECKE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


*     DATA lv_demo_1 TYPE c LENGTH 20.
*     DATA ls_demo_1 TYPE /dmo/carrier.
*     DATA lv_demo_2 TYPE /dmo/carrier_id.



*     SELECT SINGLE FROM /dmo/carrier
*         FIELDS 'Demo-1' AS a,
*                'Demo-2'  AS b
*         INTO @DATA(ls_result).
*
*     out->write( ls_result ).

*     SELECT FROM /dmo/carrier
*         FIELDS carrier_id,
*                10 as c,
*                'Demo-1' as a,
*                'Demo2' as b
*
*         WHERE carrier_id = 'AA'
*         INTO TABLE @DATA(ls_result).
*
*     out->write( ls_result ).

*    SELECT SINGLE FROM /dmo/connection
*             FIELDS airport_from_id,
*             `Demo-1` AS demo_1,
*             `Demo-2` AS demo_2,
*             '123' && '567' AS kette,
*
*             CAST( '123456' AS CHAR( 6 ) ) AS banane,
*             CAST( '123456' AS FLTP ) AS birne,
*             CAST( '123456' AS DEC( 10,2 ) ) AS dec_info
*
*             INTO @DATA(ls_demo).
*
*     Out->write( ls_demo ).

**Seite 189 Abbildung 92

*SELECT SINGLE FROM /dmo/connection
*             FIELDS '20261110' AS CHAR_8,
*
*             CAST( '20261110' AS CHAR( 4 ) ) AS char_4,
*             CAST( '20261110' AS FLTP ) AS fltp,
*             CAST( '20261110' AS DEC( 10,2 ) ) AS dec_10_2,
*             CAST( '20261110' AS INT4 ) AS integer,
*             CAST( '20261110' AS DATS ) AS date
*
*
*             INTO @DATA(ls_demo).
*
*     Out->write( ls_demo ).

**Seite 190   Abbildung 93

*SELECT FROM /dmo/customer
*         FIELDS customer_id,
*                title,
*         CASE title
*              WHEN 'Mr.' THEN 'Herr'
*              WHEN 'Mrs.' THEN 'Frau'
*              ELSE ' '
*         END AS title_DE
*
*     WHERE country_code = 'AT'
*     INTO TABLE @DATA(result_simple).
*
*     out->write( result_simple ).


**Seite 191   Abbildung 94

*     SELECT FROM /dmo/flight
*          FIELDS flight_date,
*                 seats_max,
*                 seats_occupied,
*                 CASE
*                 WHEN seats_occupied < seats_max THEN 'Sitzplätze verfügbar'
*                 WHEN seats_occupied = seats_max THEN 'Voll ausgebucht'
*                 WHEN seats_occupied > seats_max THEN 'Überbucht'
*                 ELSE   'Das ist unmöglich'
*                 END as buchungs_status
*
**            WHERE carrier_id = 'LH'
**            AND connection_id = 0400
*            INTO TABLE @DATA(result_complex).
*
*      out->write( result_complex ).

**Seite 194   Abbildung 96

*   CONSTANTS gc_number TYPE f VALUE '100.0'.

*     SELECT FROM /dmo/flight
*            FIELDS seats_max,
*                   seats_occupied,
*                   seats_max - seats_occupied  AS sitze_verfuegbar,
*
*                   CAST(
*                  (   CAST( seats_occupied AS FLTP )
*                    * CAST( 100 AS fltp )
*                  ) / CAST( seats_max AS FLTP ) AS DEC( 10,2 ) ) AS percentage_dec,
*
*
*                   (  CAST( seats_occupied AS FLTP )
*                    * @gc_number "CAST( 100 AS fltp )                 " geht auch mit Constanten
*                  ) / CAST( seats_max AS FLTP ) AS percentage_fltp
*
*                  WHERE carrier_id = 'LH'
*                  INTO TABLE @DATA(result).
*
*                  out->write( result ).


*Seite 195.

   SELECT FROM /dmo/flight
            FIELDS seats_max,
                   seats_occupied,


                   (  CAST( seats_occupied AS FLTP )
                    * CAST( 100 AS FLTP )
                  ) / CAST( seats_max AS FLTP ) AS percentage_fltp,

                    div( seats_occupied * 100, seats_max ) AS percentage_div,

                    division( seats_occupied * 100, seats_max, 2 ) AS percentage_division

                  WHERE carrier_id = 'LH'
                  INTO TABLE @DATA(result).

                  out->write( result ).

** Verwendung des Operators && in ABAP SQL   1

*       SELECT from /dmo/customer
*       FIELDS customer_id,
*
*               title && ' ' && first_name && ' ' && last_name AS full_name,
*
*               street && ',' && postal_code && ' ' && city AS adress_expr
*
*
*       WHERE country_code = 'ES'
*       into table @DATA(result).
*
*       out->write( result ).

**Seite 198  Abbildung 98 “ 101

*     SELECT FROM /dmo/customer
*            FIELDS customer_id,
*
*            street && ',' && ' ' && postal_code && ' ' && city AS adress_expr,
*
*            concat( street,
*                   concat_with_space( ',',
*                                    concat_with_space( postal_code,
*                                                       upper( city ),
*                                                        1 ), 1 ) ) AS adress_func
*
*
*           WHERE country_code = 'ES'
*           INTO table @DATA(result_concat).
*
*           out->write( result_concat ).

** Verwendung der Zeichenkettenfunktion   2

*     SELECT FROM /dmo/carrier
*            FIELDS carrier_id,
*                 name,
*                 upper( name ) AS name_upper,
*                 lower( name ) AS name_lower,
*                 initcap( name ) AS name_initcap
*
*             WHERE carrier_id = 'SR'
*             INTO TABLE @DATA(result_transform).
*
*        out->write( result_transform ).


** Verwendung der Zeichenkettenfunktion   3

*    SELECT FROM /dmo/flight
*            FIELDS flight_date,
*              CAST( flight_date AS CHAR( 8 ) ) AS flight_date_raw,
*
*              left( flight_date, 4 ) AS jahr,
*              right( flight_date, 2 ) AS tag,
*              substring( flight_date, 5, 2 ) AS monat
*
*              WHERE carrier_id = 'LH'
*              AND connection_id = '0400'
*              INTO TABLE @DATA(result_substring).
*
*              out->write( result_substring ).











   ENDMETHOD.
ENDCLASS.
