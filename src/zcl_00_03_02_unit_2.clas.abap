CLASS zcl_00_03_02_unit_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_03_02_UNIT_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   CONSTANTS c_carrier_id TYPE /dmo/carrier_id VALUE 'LH'.
*   CONSTANTS c_carrier_id TYPE /dmo/carrier_id VALUE 'XX'.

   TRY.
          DATA(carrier) = new lcl_carrier( c_carrier_id ).

          out->write( | Carrier { carrier->get_name(  ) } hat Currency { carrier->get_currency(  ) }| ).

          catch cx_abap_invalid_value.
          out->write( |Carrier { c_carrier_id } existiert nicht| ).

   ENDTRY.

  ENDMETHOD.
ENDCLASS.
