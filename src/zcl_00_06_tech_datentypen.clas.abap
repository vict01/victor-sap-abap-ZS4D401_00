CLASS zcl_00_06_tech_datentypen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_06_TECH_DATENTYPEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Eingebaute ABAP Standard Typen Vollständig

      DATA gv_num TYPE i.
      gv_num = 2147483647.     " initialwert = 0.
*      gv_num = gv_num + 1.    " funktionert nicht da es ein überlauf ist 10 Stellen

      out->write( gv_num ).

      DATA gv_name type string.    " Beliebige Zeichen und Länge
      gv_name = 'Hallo Stefan'.
      out->write( gv_name ).

      DATA datum TYPE d.
      out->write( datum ).     " audgabe in JJJJMMTT

      DATA zeit TYPE t.
      out->write( zeit ).     " Ausgabe HHMMSS

* Unvollständig

      DATA name TYPE c LENGTH 10 VALUE 'Breidenbach'.
      out->write( name ).

      DATA plz TYPE n LENGTH 5.
      plz = 37175.
      out->write( plz ).

      DATA erg TYPE p LENGTH 16 DECIMALS 14.
      erg = 10 / 3.
      out->write( erg ).




  ENDMETHOD.
ENDCLASS.
