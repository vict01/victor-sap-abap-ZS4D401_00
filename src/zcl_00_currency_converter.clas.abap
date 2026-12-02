CLASS zcl_00_currency_converter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS convert
      IMPORTING
        amount        TYPE decfloat34
        source_curr   TYPE waers
        target_curr   TYPE waers
      EXPORTING
        error_text    TYPE string
      RETURNING
        VALUE(result) TYPE decfloat34.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_CURRENCY_CONVERTER IMPLEMENTATION.


  METHOD convert.

    CLEAR error_text.

    IF source_curr = 'USD' AND target_curr = 'EUR'.

      result = amount * '0.92'.

    ELSEIF source_curr = 'EUR' AND target_curr = 'USD'.

      result = amount / '0.92'.

    ELSEIF source_curr = target_curr.

      result = amount.

    ELSE.

      error_text = |Währung { source_curr } nach { target_curr } wird nicht unterstützt|.
      RETURN.

    ENDIF.

  ENDMETHOD.
ENDCLASS.
