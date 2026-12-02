CLASS zcl_00_46_singleton_pattern DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_46_SINGLETON_PATTERN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA connection TYPE REF TO lcl_connection.
  DATA t_connections TYPE TABLE OF REF TO lcl_connection.
  DATA gv_count TYPE I.

*  connection = NEW #(  ).                              " Das funktioniert bei einer Factory Methode nicht


  connection = lcl_connection=>get_connection(
                              airlineid = 'LH'
                       connectionnumber = '0400' ).

  APPEND connection TO t_connections.


  connection = lcl_connection=>get_connection(
                              airlineid = 'AA'
                       connectionnumber = '0017' ).

  APPEND connection TO t_connections.


    connection = lcl_connection=>get_connection(
                              airlineid = 'AA'
                       connectionnumber = '0017' ).

  APPEND connection TO t_connections.

  LOOP AT t_connections INTO connection.

  out->write( connection->get_attributes(  ) ).

  ENDLOOP.

  out->write( |Es wurden dennoch| && | | && lcl_connection=>get_n_o_connections(  ) && | | && |Instanzen erstellt| ).





  ENDMETHOD.
ENDCLASS.
