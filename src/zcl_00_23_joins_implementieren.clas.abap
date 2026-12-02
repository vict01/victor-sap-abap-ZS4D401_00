CLASS zcl_00_23_joins_implementieren DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_23_JOINS_IMPLEMENTIEREN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

** 1. Beispiel
** Select Anweisung füe eine Einzelsatz carrier_id
*
*  SELECT SINGLE FROM /dmo/carrier
*  FIELDS carrier_id, name, currency_code
*  WHERE carrier_id = 'LH'
*  INTO @DATA(ls_result).
*
*  out->write( ls_result ).
*
** ENDSELECT.   " wenn kein single
*
** 1. Beispiel
** Select Anweisung füe eine Einzelsatz connection_id
*
*  SELECT SINGLE FROM /dmo/connection
*  FIELDS carrier_id, connection_id, airport_from_id, airport_to_id
*  WHERE carrier_id = 'LH'
*  INTO @DATA(ls_result2).
*
*  out->write( ls_result2 ).

* 3 Beispiel Inner Join beide Tabellen zusammen

*SELECT FROM /dmo/carrier
*INNER JOIN /dmo/connection
*        ON /dmo/carrier~carrier_id = /dmo/connection~carrier_id  " Join Bedingung
*  FIELDS /dmo/carrier~carrier_id,
*         /dmo/carrier~name AS carrier_name,  " Ohne AS Carrier_Name steht nur Name in der Ausgabe
*         /dmo/connection~connection_id,
*         /dmo/connection~airport_from_id,
*         /dmo/connection~airport_to_id,
*         /dmo/carrier~currency_code
*  WHERE /dmo/carrier~currency_code = 'USD'
*
*  INTO TABLE @DATA(ls_result).
*
*  out->write( ls_result ).



* 4 Beispiel Inner Join

*SELECT FROM /dmo/carrier
*INNER JOIN /dmo/connection
*        ON /dmo/carrier~carrier_id = /dmo/connection~carrier_id  " Join Bedingung
*  FIELDS  /dmo/carrier~carrier_id,
*          name AS carrier_name,  " Ohne AS Carrier_Name steht nur Name in der Ausgabe
*          connection_id,
*          airport_from_id,
*          airport_to_id,
*          currency_code
*
*  WHERE /dmo/carrier~currency_code = 'USD'
*
*  INTO TABLE @DATA(ls_result).
*
*  out->write( ls_result ).



* 5 Beispiel Inner Join Aliase

*SELECT FROM /dmo/carrier AS a
*INNER JOIN /dmo/connection AS b
*        ON a~carrier_id = b~carrier_id  " Join Bedingung
*  FIELDS  a~carrier_id,
*          name AS carrier_name,  " Ohne AS Carrier_Name steht nur Name in der Ausgabe
*          connection_id,
*          airport_from_id,
*          airport_to_id,
*          currency_code
*
*  WHERE a~currency_code = 'EUR'
*
*  INTO TABLE @DATA(ls_result).
*
*  out->write( ls_result ).

* 6. Beispiel Erforderliche Aliase in Self Joins

*  SELECT FROM /dmo/connection AS a
*   INNER JOIN /dmo/connection AS b
*           ON a~airport_to_id = b~airport_from_id " Join Bedingung
*          AND a~airport_from_id <> b~airport_to_id " Rückflüge ausgeschlossen
*
*          FIELDS  a~airport_from_id,
*                  concat_with_space( a~carrier_id, a~connection_id, 1 ) AS Erster_Flug,
*
*
*                  a~airport_to_id AS ueber_airport_id,
*                  concat_with_space( b~carrier_id, b~connection_id, 1 ) AS Zweiter_Flug,
*
*                  b~airport_to_id
*
*                  WHERE a~airport_from_id = 'FRA'
*
*                  INTO TABLE @DATA(ls_result).
*
*                  out->write( ls_result ).


*Left outer Join / right outer Join

SELECT FROM /dmo/carrier AS a
LEFT OUTER JOIN /dmo/connection AS b
        ON a~carrier_id = b~carrier_id  " Join Bedingung
  FIELDS  a~carrier_id,
          name AS carrier_name,  " Ohne AS Carrier_Name steht nur Name in der Ausgabe
          connection_id,
          airport_from_id,
          airport_to_id,
          currency_code

  WHERE a~currency_code = 'EUR'

  INTO TABLE @DATA(ls_result).

  out->write( ls_result ).

* Beispiel concat_with_space ABAP SQL
******************************************

*SELECT SINGLE FROM /dmo/connection
*      FIELDS concat_with_space(
*        'Hello',
*        'World',
*        1
*      )
*      INTO @DATA(result).
*
*    out->write( result ).
*
*
** Beispiel ABAP
*******************************************
*DATA(result2) = ``.
*
*CONCATENATE 'Hallo' 'Stefan'
*  INTO result2
*  SEPARATED BY space.
*
*out->write( result2 ).



   ENDMETHOD.
ENDCLASS.
