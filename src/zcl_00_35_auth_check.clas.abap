CLASS zcl_00_35_auth_check DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_35_AUTH_CHECK IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   AUTHORITY-CHECK OBJECT '/DMO/TRVL'
                       ID 'DMO/CNTRY' FIELD 'DE'
                       ID 'ACTVT' FIELD '03'.

   AUTHORITY-CHECK OBJECT '/DMO/TRVL'
                       ID 'DMO/CNTRY' FIELD 'US'
                       ID 'ACTVT' FIELD '03'.

    IF sy-subrc <> 0.
       out->write( |Anzeige Berechtigung für Land 'US| ).
    ELSE.
       out->Write( |Keine Anzeigeberechtigung für Land 'DE| ).
    ENDIF.

****************************************************************************

* out->write( '--------------------------------------------------------' ) .
*
* AUTHORITY-CHECK OBJECT '/DMO/TRVL'
*                       ID 'DMO/CNTRY' FIELD 'ZW'
*                       ID 'ACTVT' FIELD '03'.
*
*    IF sy-subrc = 0.
*       out->write( |Anzeige Berechtigung für Land 'ZW| ).
*    ELSE.
*       out->Write( |Keine Anzeigeberechtigung für Land 'ZW| ).
*    ENDIF.
*
*  SELECT FROM /dmo/airport
*         FIELDS airport_id, name, country
*         INTO TABLE @DATA(airports).
*
*    out->write( |Gesamtanzal der Flughäfen { lines( airports ) }| ).
*
*   LOOP AT airports ASSIGNING FIELD-SYMBOL(<airp>).
*
*       AUTHORITY-CHECK OBJECT '/DMO/TRVL'
*                       ID 'DMO/CNTRY' FIELD <airp>-country
*                       ID 'ACTVT' FIELD '03'.
*
*    If sy-subrc <> 0.
*    DELETE airports INDEX sy-tabix.
*    ENDIF.
*
*   ENDLOOP.
*
*   out->write( |Flughäfen nach dem Authotity Check { lines( airports ) } | ).
*
*   Sort airports BY country.
*
*   out->write( airports ).




   ENDMETHOD.
ENDCLASS.
