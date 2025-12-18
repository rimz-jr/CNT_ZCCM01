*"* use this source file for any type of declarations (class
*"* definitions, interfaces or type declarations) you need for
*"* components in the private section
*&---------------------------------------------------------------------*
*& Class lcl_gui_alv_grid
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
CLASS lcl_gui_alv_grid DEFINITION INHERITING FROM cl_gui_alv_grid FRIENDS zcl_ca_grid_tool.
  PUBLIC SECTION.
    DATA at_data_table TYPE lvc_t_data.
    METHODS optimize_columns.
    METHODS free_mt_outtab.   "  CHANGING ct_data TYPE table.
    METHODS set_grid_name IMPORTING iv_name TYPE string.
  PROTECTED SECTION.
    METHODS set_data_table REDEFINITION.
  PRIVATE SECTION.
    DATA arf_tool TYPE REF TO zcl_ca_grid_tool.
ENDCLASS.
CLASS lcl_html_event_handler DEFINITION.
  PUBLIC SECTION.
    METHODS on_sapevent FOR EVENT sapevent OF cl_gui_html_viewer
      IMPORTING action
                  frame
                  getdata
                  postdata
                  query_table.

ENDCLASS.
CLASS zcl_ca_grid_tool DEFINITION LOCAL FRIENDS lcl_gui_alv_grid.


      DEFINE _l_modi_cell.
      crf_data_changed->modify_cell( i_row_id    = ls_grp-row_id
                                     i_tabix     = ls_grp-tabix
                                     i_fieldname = &1
                                     i_value     = &2 ).
    END-OF-DEFINITION.
    DEFINE _l_event_handler.
      IF &1 IS NOT INITIAL.
        SET HANDLER &2 FOR arf_grid.
      ENDIF.
    END-OF-DEFINITION.
    DEFINE _l_add_button.
      IF &1 IS NOT INITIAL.
        APPEND VALUE #( function  = &2
                        icon      = &3
                        quickinfo = &4
                        butn_type = &5
                        disabled  = &6
                        text      = &7
                        checked   = &8 ) TO crf_object->mt_toolbar.
      ENDIF.
    END-OF-DEFINITION.
