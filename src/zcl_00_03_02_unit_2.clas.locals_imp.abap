*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_carrier definition create public.

  public section.

      METHODS constructor
            IMPORTING i_carrier_id  TYPE /dmo/carrier_id
            RAISING cx_abap_invalid_value.

      Methods get_name      RETURNING VALUE(r_result) TYPE /dmo/carrier_name.

      Methods get_currency  RETURNING VALUE(r_result) TYPE /dmo/currency_code.

  protected section.
  private section.

     DATA carrier_data TYPE /dmo/carrier.

endclass.

class lcl_carrier implementation.

  method constructor.

      SELECT SINGLE *
          FROM /dmo/carrier
          WHERE carrier_id = @i_carrier_id
          INTO @me->carrier_data.

      IF sy-subrc <> 0.

         RAISE EXCEPTION TYPE cx_abap_invalid_value.

     ENDIF.

    endmethod.


  method get_currency.

   r_result = me->carrier_data-currency_code.

  endmethod.

  method get_name.

   r_result = me->carrier_data-name.

  endmethod.

endclass.
