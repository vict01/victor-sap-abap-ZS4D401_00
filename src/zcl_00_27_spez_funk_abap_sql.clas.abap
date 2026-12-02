CLASS zcl_00_27_spez_funk_abap_sql DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_27_SPEZ_FUNK_ABAP_SQL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*Beispiel Seite 210  ABB 106

*    SELECT FROM /dmo/travel
*        FIELDS begin_date,
*               end_date,
*               is_valid( begin_date )                   AS valid,
*
*               add_days( begin_date, 7 )                AS add_7_days,
*               add_months( begin_date, 3 )              AS add_3_month,
*               days_between( begin_date, end_date )     AS duration,
*
*               weekday( begin_date )                    AS weekday,
*               extract_month( begin_date )              AS month,
*               dayname( begin_date )                    AS day_name
*
**          WHERE customer_id = '000001'
**         AND days_between( begin_date, end_date ) = 0
*          WHERE days_between( begin_date, end_date ) > 10  " oder so
*
*          INTO TABLE @DATA(result).
*
*          out->write( result ).



**Beispiel Seite 212 Abbildung 108

*    SELECT FROM /dmo/travel
*         FIELDS lastchangedat,
*                CAST( lastchangedat AS DEC( 15,0 ) ) AS latstchangedat_short,
*
*                tstmp_to_dats( tstmp = CAST( lastchangedat AS DEC( 15,0 ) ),
*                               tzone = CAST( 'UTC-5' AS CHAR( 6 ) )
*                               "client = ... ,
*                               "on_error = ...
*                             ) AS date_est,
*                tstmp_to_tims( tstmp = CAST( lastchangedat AS DEC( 15,0 ) ),
*                               tzone = CAST( 'UTC-5' AS CHAR( 6 ) )
*                             ) AS time_est
*
*          WHERE customer_id = '000001'
*           INTO TABLE @DATA(result_date_time).
*
*    out->write( result_date_time ).

********************************************************************
    out->write(  `-------------------------------------------------------------------------` ).

*    SELECT FROM /dmo/connection
*          FIELDS distance,
*                 distance_unit,
*
*                 unit_conversion( quantity = CAST( distance AS QUAN ),
*                                  source_unit = distance_unit,
*                                  target_unit = CAST( 'MI' AS UNIT ) ) AS entfernung_mi
*
*                 where airport_from_id = 'FRA'
*                       INTO TABLE @DATA(result_unit).
*
*            out->write( result_unit ).

*    DATA(heute) = cl_abap_context_info=>get_system_date(  ).
*
*    SELECT FROM /dmo/travel
*           FIELDS total_price,
*                 currency_code,
*
*                 currency_conversion( amount  = total_price,
*                                      source_currency = currency_code,
*                                      target_currency = 'USD',
*                                      exchange_rate_date = @heute ) AS total_price_eur
*
*                        WHERE customer_id = '000001' AND currency_code <> 'USD'
*
*                        INTO TABLE @DATA(result_currency).
*                out->write( result_currency ).



** Beispiel mit eigener klasse

    DATA(converter) = NEW zcl_00_currency_converter( ).

    SELECT FROM /dmo/travel
      FIELDS total_price,
             currency_code
      WHERE customer_id = '0000002'
        AND currency_code <> 'EUR'
      INTO TABLE @DATA(result_currency).

    LOOP AT result_currency ASSIGNING FIELD-SYMBOL(<travel>).

      DATA(error_text) = VALUE string( ).

      DATA(result_eur) = converter->convert(
        EXPORTING
          amount      = CONV decfloat34( <travel>-total_price )
          source_curr = <travel>-currency_code
          target_curr = 'EUR'
        IMPORTING
          error_text  = error_text
      ).

      IF error_text IS NOT INITIAL.

        out->write( error_text ).

      ELSE.

        out->write(
          |Original: { <travel>-total_price } { <travel>-currency_code }|
        ).

        out->write(
          |Umgerechnet: { result_eur } EUR|
        ).

*        out->write( result_currency ).

      ENDIF.

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
