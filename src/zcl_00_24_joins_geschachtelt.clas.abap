CLASS zcl_00_24_joins_geschachtelt DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_24_JOINS_GESCHACHTELT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

** 2 Quellen

*Left outer Join / right outer Join

*SELECT FROM /dmo/carrier AS a
*LEFT OUTER JOIN /dmo/connection AS b
*        ON a~carrier_id = b~carrier_id  " Join Bedingung
*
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

*  out->write( ls_result ).

** 3 Quellen

*SELECT FROM (  /dmo/carrier AS a
* LEFT OUTER JOIN /dmo/connection AS b
*        ON a~carrier_id = b~carrier_id  " Join Bedingung
*            )
*
*LEFT OUTER JOIN /dmo/airport AS apf
*        ON b~airport_from_id = apf~airport_id
*
*  FIELDS  a~carrier_id,
*          a~name AS carrier_name,  " Ohne AS Carrier_Name steht nur Name in der Ausgabe
*          connection_id,
*          airport_from_id,
*          airport_to_id,
*          apf~city,
*          currency_code
*
*  WHERE a~currency_code = 'EUR'
*
*  INTO TABLE @DATA(ls_result).
*
*  out->write( ls_result ).

** 4 Quellen

*SELECT FROM ( (    /dmo/carrier AS a
* LEFT OUTER JOIN /dmo/connection AS b
*        ON a~carrier_id = b~carrier_id  " Join Bedingung
*            )
*
*LEFT OUTER JOIN /dmo/airport AS apf
*        ON b~airport_from_id = apf~airport_id
*
*            )
*
*LEFT OUTER JOIN /dmo/airport AS apt
*        ON b~airport_to_id = apt~airport_id
*
*  FIELDS  a~carrier_id,
*          a~name AS carrier_name,  " Ohne AS Carrier_Name steht nur Name in der Ausgabe
*          connection_id,
*          airport_from_id,
*          apf~city AS from_city,
*          airport_to_id,
*          apt~city AS to_city,
*          currency_code
*
*  WHERE a~currency_code = 'EUR'
*
*  INTO TABLE @DATA(ls_result).
*
*  out->write( ls_result ).

** Joins nur auf der rechten Seite

SELECT FROM /dmo/carrier AS a
 LEFT OUTER JOIN
        ( (  /dmo/connection AS b

 LEFT OUTER JOIN /dmo/airport AS apf
        ON b~airport_from_id = apf~airport_id

           )
 LEFT OUTER JOIN /dmo/airport AS apt
        ON b~airport_to_id = apt~airport_id
           )

       ON a~carrier_id = b~carrier_id


  FIELDS  a~carrier_id,
          a~name AS carrier_name,  " Ohne AS Carrier_Name steht nur Name in der Ausgabe
          connection_id,
          airport_from_id,
          apf~city AS from_city,
          airport_to_id,
          apt~city AS to_city,
          currency_code

  WHERE a~currency_code = 'EUR'

  INTO TABLE @DATA(ls_result).

  out->write( ls_result ).

   ENDMETHOD.
ENDCLASS.
