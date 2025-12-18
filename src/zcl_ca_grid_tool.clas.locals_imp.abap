*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

CLASS lcl_gui_alv_grid IMPLEMENTATION.
  METHOD optimize_columns.
    optimize_all_cols( ).
  ENDMETHOD.
  METHOD free_mt_outtab.
    FREE me->mt_outtab.
*    GET REFERENCE OF ct_data INTO me->mt_outtab.
  ENDMETHOD.
  METHOD set_grid_name.
    m_name = iv_name.
  ENDMETHOD.
  METHOD set_data_table.
    super->set_data_table( EXPORTING
                             no_of_lines = no_of_lines
                             first_line  = first_line
                           CHANGING
                             data_table  = data_table
                           EXCEPTIONS
                             error       = 1                " Errors
                             OTHERS      = 2 ).
    IF arf_tool IS BOUND.
      IF arf_tool->on_set_data_table( CHANGING ct_data_table = data_table ) IS NOT INITIAL.
        super->set_data_table( EXPORTING
                                 no_of_lines = no_of_lines
                                 first_line  = first_line
                               CHANGING
                                 data_table  = data_table
                               EXCEPTIONS
                                 error       = 1                " Errors
                                 OTHERS      = 2 ).
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
*CLASS zcl_ca_grid_tool DEFINITION LOCAL FRIENDS lcl_gui_alv_grid.

CLASS lcl_html_event_handler  IMPLEMENTATION.
  METHOD on_sapevent.
    CHECK action IS NOT INITIAL.

  ENDMETHOD.
ENDCLASS.
