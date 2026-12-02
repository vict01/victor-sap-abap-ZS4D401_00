*"* use this source file for your ABAP unit test classes
CLASS ltcl_test DEFINITION FINAL FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.

    METHODS test_succes FOR TESTING.

    METHODS test_exception FOR TESTING.

ENDCLASS.


CLASS ltcl_test IMPLEMENTATION.



  METHOD test_succes.

* Vorbereitung: Eine beliebige carrier_id aus der Datenbank auslesen

          SELECT SINGLE
          FROM /dmo/carrier
          FIELDS carrier_id
          INTO @DATA(carrier_ID).

      IF sy-subrc <> 0.
       " Keine Daten in der Tabelle /dmo/carrier, test stoppen
      cl_abap_unit_assert=>fail( 'Für den Test ist mindestens ein Eintrag erforderlich in der Tabelle /dmo/carrier' ).
      ENDIF.

* Jetzt führen wir den Methoden Test aus

       TRY.

       DATA(carrier) = lcl_data=>get_carrier( carrier_id ).

       CATCH cx_abap_invalid_value.

       cl_abap_unit_assert=>fail(
         msg    = 'Unzulässige Ausnahme'
*         level  = if_abap_unit_constant=>severity-medium
*         quit   = if_abap_unit_constant=>quit-test
         detail = 'Methode lcl_data=>get_carrier( ) löst eine Ausnahme aus obwohl die nicht vorgesehen war' ).

       DATA var1 TYPE i.

       DATA var2 Type i.

        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  =  var1
            exp                  =  var2
*            ignore_hash_sequence = abap_false
*            tol                  =
*            msg                  =
*            level                = if_abap_unit_constant=>severity-medium
*            quit                 = if_abap_unit_constant=>quit-test
*          RECEIVING
*            assertion_failed     =
        ).

          cl_abap_unit_assert=>fail(
            msg    = 'Geben hier einen kurzen text ein'
*            level  = if_abap_unit_constant=>severity-medium
*            quit   = if_abap_unit_constant=>quit-test
            detail = 'Optional gib eine längere Erklärung'
          ).

        ENDTRY.

  ENDMETHOD.

  METHOD test_exception.

* Hier geben wir eine carrier_id an, die Hoffentlich noch nicht in der Datenbank vorhanden ist

      CONSTANTS c_wrong_carrier_id TYPE /dmo/carrier_id VALUE 'XX'.

* Vorbereitung: Stellen sicher, das die carrier_id nicht in der Datenbank  vorhanden ist.

          SELECT SINGLE
          FROM /dmo/carrier
          FIELDS carrier_id
          WHERE carrier_id = 'XX'
          INTO @DATA(carrier_ID).

          IF sy-subrc <> 0.
       " Carrier existiert in der Tabelle /dmo/carrier, test stoppen

          cl_abap_unit_assert=>skip(
             msg    = |Carrier { c_wrong_carrier_id } existiert nicht in der Datenbank|
*            level  = if_abap_unit_constant=>severity-high
*            quit   = if_abap_unit_constant=>quit-test
            detail = 'Wenn DB Tabelle /dmo/carrier einen Eintrag enthält' && |mit Carrier_id = '{ c_wrong_carrier_id }'|
                      && 'ist es nicht möglich die Ausnahme zu prüfen' ).
           ENDIF.

* Jetzt den Test der Methode lcl_data=>get_carrier( ) durchführen

           TRY.

             DATA(carrier) = lcl_data=>get_carrier( carrier_id ).

             cl_abap_unit_assert=>fail(
               msg    = 'Keine Ausnahme'
*               level  = if_abap_unit_constant=>severity-medium
*               quit   = if_abap_unit_constant=>quit-test
               detail = 'Methode lcl_data=>get_carrier( löst eine Ausnahme aus obwohl sie dies nicht tun sollte' ).

            catch cx_abap_invalid_value.

        ENDTRY.

  ENDMETHOD.

ENDCLASS.
