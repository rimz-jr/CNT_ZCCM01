*&---------------------------------------------------------------------*
*&  Subroutinenpool           zccaa20
*&---------------------------------------------------------------------*
PROGRAM ZCCAA20
  MESSAGE-ID ZCCA02.

*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_CONTAINER
*&---------------------------------------------------------------------*
FORM alv_cl_get_container
  USING
    VALUE(p_splitter) TYPE REF TO cl_gui_splitter_container
    VALUE(p_row) TYPE i
    VALUE(p_column) TYPE i
  CHANGING
    p_dock_cont TYPE REF TO cl_gui_container.

  CLEAR p_dock_cont.

  CALL METHOD p_splitter->get_container
    EXPORTING
      row       = p_row
      column    = p_column
    RECEIVING
      container = p_dock_cont.

ENDFORM.                    " ALV_CL_GET_CONTAINER
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_CREATE_OBJ_CUST_CONT
*&---------------------------------------------------------------------*
FORM alv_cl_create_obj_cust_cont
  USING
    VALUE(p_cont_name) TYPE scrfname
  CHANGING
    p_cust_cont TYPE REF TO cl_gui_custom_container.

  CLEAR p_cust_cont.

* Container for Custom Controls in the Screen Area
  CREATE OBJECT p_cust_cont
    EXPORTING
      container_name              = p_cont_name
    EXCEPTIONS
      cntl_error                  = 1
      cntl_system_error           = 2
      create_error                = 3
      lifetime_error              = 4
      lifetime_dynpro_dynpro_link = 5.

ENDFORM.                    " ALV_CL_CREATE_OBJ_CUST_CONT
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_CREATE_OBJ_DOCK_CONT
*&---------------------------------------------------------------------*
FORM alv_cl_create_obj_dock_cont
  USING
    VALUE(p_repid) TYPE sy-repid
    VALUE(p_dynnr) TYPE sy-dynnr
    VALUE(p_extension)
    VALUE(p_side)
  CHANGING
    p_docking_container TYPE REF TO cl_gui_docking_container.

  CLEAR p_docking_container.

* Container for Custom Controls in the Screen Area
*  DATA:
*    L_REPID TYPE SY-REPID,
*    L_DYNNR TYPE SY-DYNNR.

*  L_REPID = SY-REPID.
*  L_DYNNR = SY-DYNNR.

  CREATE OBJECT p_docking_container
    EXPORTING
      repid     = p_repid
      dynnr     = p_dynnr
      extension = p_extension
      side      = p_side.

ENDFORM.                    " ALV_CL_CREATE_OBJ_DOCK_CONT
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_CREATE_OBJ_ALV_GRID
*&---------------------------------------------------------------------*
FORM alv_cl_create_obj_alv_grid
  USING
    VALUE(p_container)
  CHANGING
    p_alv_grid TYPE REF TO cl_gui_alv_grid.

  CLEAR p_alv_grid.

* Create an instance of alv control
  CREATE OBJECT p_alv_grid
    EXPORTING
      i_parent = p_container.
*      I_APPL_EVENTS = zca01_x.

ENDFORM.                    " ALV_CL_CREATE_OBJ_ALV_GRID
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_CREATE_OBJ_ALV_GRID_X
*&---------------------------------------------------------------------*
FORM alv_cl_create_obj_alv_grid_x
  USING
    VALUE(p_container)
  CHANGING
    p_alv_grid TYPE REF TO cl_gui_alv_grid.

  CLEAR p_alv_grid.

* Create an instance of alv control
  CREATE OBJECT p_alv_grid
    EXPORTING
      i_parent      = p_container
      i_appl_events = zca01_x.

ENDFORM.                    " ALV_CL_CREATE_OBJ_ALV_GRID_X
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_REFRESH_TABLE_DISPLAY
*&---------------------------------------------------------------------*
FORM alv_cl_refresh_table_display
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.
  DATA:
    ls_stable TYPE lvc_s_stbl.

  CHECK p_alv_grid IS NOT INITIAL.

  ls_stable-row = 'X'.
  ls_stable-col = 'X'.

  CALL METHOD p_alv_grid->refresh_table_display
    EXPORTING
      is_stable = ls_stable.

ENDFORM.                    " ALV_CL_REFRESH_TABLE_DISPLAY
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_REFRESH_TABLE_DISPLAY_X
*&---------------------------------------------------------------------*
FORM alv_cl_refresh_table_display_x
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
  CHANGING
    ps_stable TYPE lvc_s_stbl.

  CHECK p_alv_grid IS NOT INITIAL.

  ps_stable-row = 'X'.
  ps_stable-col = 'X'.

  CALL METHOD p_alv_grid->refresh_table_display
    EXPORTING
      is_stable = ps_stable.

ENDFORM.                    " ALV_CL_REFRESH_TABLE_DISPLAY_X
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FREE_DOCKING_CONTAINER
*&---------------------------------------------------------------------*
FORM alv_cl_free_docking_container
  CHANGING
    p_alv_grid TYPE REF TO cl_gui_alv_grid
    p_cont TYPE REF TO cl_gui_docking_container.

  IF p_alv_grid IS NOT INITIAL.
    CALL METHOD p_alv_grid->free.
    CLEAR p_alv_grid.
  ENDIF.

  IF p_cont IS NOT INITIAL.
    CALL METHOD p_cont->free.
    CLEAR p_cont.
  ENDIF.

ENDFORM.                    " ALV_CL_FREE_DOCKING_CONTAINER
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FREE_CUSTOMER_CONTAINER
*&---------------------------------------------------------------------*
FORM alv_cl_free_customer_container
  CHANGING
    p_alv_grid TYPE REF TO cl_gui_alv_grid
    p_cont TYPE REF TO cl_gui_custom_container.

  IF p_alv_grid IS NOT INITIAL.
    CALL METHOD p_alv_grid->free.
    CLEAR p_alv_grid.
  ENDIF.

  IF p_cont IS NOT INITIAL.
    CALL METHOD p_cont->free.
    CLEAR p_cont.
  ENDIF.

ENDFORM.                    " ALV_CL_FREE_CUSTOMER_CONTAINER
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FREE_GUI_CONTAINER
*&---------------------------------------------------------------------*
FORM alv_cl_free_gui_container
  CHANGING
    p_alv_grid TYPE REF TO cl_gui_alv_grid
    p_cont TYPE REF TO cl_gui_container.

  IF p_alv_grid IS NOT INITIAL.
    CALL METHOD p_alv_grid->free.
    CLEAR p_alv_grid.
  ENDIF.

  IF p_cont IS NOT INITIAL.
    CALL METHOD p_cont->free.
    CLEAR p_cont.
  ENDIF.

ENDFORM.                    " ALV_CL_FREE_GUI_CONTAINER
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_EXTENSION
*&---------------------------------------------------------------------*
FORM alv_cl_get_extension
  USING
    VALUE(p_cont) TYPE REF TO cl_gui_docking_container
  CHANGING
    p_extension.

  CALL METHOD p_cont->get_extension
    IMPORTING
      extension         = p_extension
    EXCEPTIONS
      cntl_error        = 1
      cntl_system_error = 2
      OTHERS            = 3.

ENDFORM.                    " ALV_CL_GET_EXTENSION
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_SELECTED_ROWS
*&---------------------------------------------------------------------*
FORM alv_cl_get_selected_rows
  TABLES
    pt_rows TYPE lvc_t_row
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->get_selected_rows
    IMPORTING
      et_index_rows = pt_rows[].

* 소계,총계행 제외
  DELETE pt_rows
    WHERE rowtype IS NOT INITIAL.

ENDFORM.                    " ALV_CL_GET_SELECTED_ROWS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_SELECTED_ROWS_X
*&---------------------------------------------------------------------*
FORM alv_cl_get_selected_rows_x
  TABLES
    pt_rows TYPE lvc_t_row
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.
  DATA:
    lt_ceno TYPE lvc_t_ceno WITH HEADER LINE,
    lt_rows TYPE lvc_t_row WITH HEADER LINE.

  CHECK p_alv_grid IS NOT INITIAL.

  CLEAR:
    pt_rows[].

  PERFORM alv_cl_get_selected_rows
    TABLES
      lt_rows
    USING
      p_alv_grid.

  IF lt_rows[] IS INITIAL.
*   체크한 행이 없을 경우 커서 있는 행 확인
    CALL METHOD p_alv_grid->get_selected_cells_id
      IMPORTING
        et_cells = lt_ceno[].

*   중복 행 제거
    SORT lt_ceno BY
      row_id.
    DELETE ADJACENT DUPLICATES FROM lt_ceno
      COMPARING
        row_id.

    LOOP AT lt_ceno
      WHERE row_id GT 0.  "소계,총계행 제외

      pt_rows-index = lt_ceno-row_id.
      APPEND pt_rows.
      CLEAR pt_rows.

      CLEAR:
        lt_ceno.
    ENDLOOP.
  ELSE.
    LOOP AT lt_rows
      WHERE rowtype EQ space.  "소계,총계행 제외

      APPEND lt_rows TO pt_rows.

      CLEAR:
        lt_rows.
    ENDLOOP.
  ENDIF.

ENDFORM.                    " ALV_CL_GET_SELECTED_ROWS_X
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_GET_SELECTED_ROWS
*&---------------------------------------------------------------------*
FORM alv_fc_get_selected_rows
  TABLES
    pt_list
    pt_rows TYPE lvc_t_row
  USING
    VALUE(p_box_fieldname).
  DATA:
    l_tabix      TYPE sy-tabix,
    ls_dyn_where TYPE zca01_s_dyn_sel.

  CONCATENATE
    p_box_fieldname
    ` EQ zca01_x`
    INTO ls_dyn_where.

  LOOP AT pt_list
    WHERE (ls_dyn_where).
    l_tabix = sy-tabix.

    pt_rows-index = l_tabix.

    APPEND pt_rows.
    CLEAR pt_rows.

    CLEAR:
      pt_list.
  ENDLOOP.

ENDFORM.                    " ALV_FC_GET_SELECTED_ROWS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_SELECTED_COLUMNS
*&---------------------------------------------------------------------*
FORM alv_cl_get_selected_columns
  TABLES
    pt_cols TYPE lvc_t_col
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->get_selected_columns
    IMPORTING
      et_index_columns = pt_cols[].

ENDFORM.                    " ALV_CL_GET_SELECTED_COLUMNS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_FRONTEND_LAYOUT
*&---------------------------------------------------------------------*
FORM alv_cl_get_frontend_layout
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
  CHANGING
    ps_alv_layout TYPE lvc_s_layo.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->get_frontend_layout
    IMPORTING
      es_layout = ps_alv_layout.

ENDFORM.                    " ALV_CL_GET_FRONTEND_LAYOUT
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_FRONTEND_LAYOUT
*&---------------------------------------------------------------------*
FORM alv_cl_set_frontend_layout
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(ps_alv_layout) TYPE lvc_s_layo.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->set_frontend_layout
    EXPORTING
      is_layout = ps_alv_layout.

ENDFORM.                    " ALV_CL_SET_FRONTEND_LAYOUT
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_FRONTEND_FIELDCAT
*&---------------------------------------------------------------------*
FORM alv_cl_get_frontend_fieldcat
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
  CHANGING
    pt_fieldcatalog TYPE lvc_t_fcat.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->get_frontend_fieldcatalog
    IMPORTING
      et_fieldcatalog = pt_fieldcatalog.

ENDFORM.                    " ALV_CL_GET_FRONTEND_FIELDCAT
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_FRONTEND_FIELDCAT
*&---------------------------------------------------------------------*
FORM alv_cl_set_frontend_fieldcat
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(pt_fieldcatalog) TYPE lvc_t_fcat.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->set_frontend_fieldcatalog
    EXPORTING
      it_fieldcatalog = pt_fieldcatalog.

ENDFORM.                    " ALV_CL_SET_FRONTEND_FIELDCAT
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_FILTER_CRITERIA
*&---------------------------------------------------------------------*
FORM alv_cl_get_filter_criteria
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(pt_filter) TYPE lvc_t_filt.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->get_filter_criteria
    IMPORTING
      et_filter = pt_filter.

ENDFORM.                    " ALV_CL_GET_FILTER_CRITERIA
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_FILTER_CRITERIA
*&---------------------------------------------------------------------*
FORM alv_cl_set_filter_criteria
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(pt_filter) TYPE lvc_t_filt.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->set_filter_criteria
    EXPORTING
      it_filter = pt_filter.

ENDFORM.                    " ALV_CL_SET_FILTER_CRITERIA
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_CHECK_CHANGED_DATA
*&---------------------------------------------------------------------*
FORM alv_cl_check_changed_data
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.

  CHECK p_alv_grid IS NOT INITIAL.

  DATA:
    l_valid TYPE char01.

  CALL METHOD p_alv_grid->check_changed_data
    IMPORTING
      e_valid = l_valid.

ENDFORM.                    " ALV_CL_CHECK_CHANGED_DATA
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_TABLE_AFTER_SAVE
*&---------------------------------------------------------------------*
FORM alv_cl_set_table_after_save
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.
  DATA:
    lt_cell     TYPE lvc_t_cell WITH HEADER LINE,
    lt_fdcat    TYPE lvc_t_fcat WITH HEADER LINE,
    l_fieldname TYPE lvc_fname.

* 선택 셀
  PERFORM alv_cl_get_selected_cells
    USING
      p_alv_grid
    CHANGING
      lt_cell[].

* 메세지 출력을 위하여 현재 커서가 있는 셀의 위치를 이동
  PERFORM alv_cl_shift_curr_cell_via_id
    USING
      p_alv_grid.

  CHECK lt_cell[] IS NOT INITIAL.

* Fieldcatalog
  PERFORM alv_cl_get_frontend_fieldcat
    USING
      p_alv_grid
    CHANGING
      lt_fdcat[].

* 선택 셀
  READ TABLE lt_cell INDEX 1.

* 커서를 잠시 옮겨 놓을 필드 선택
  LOOP AT lt_fdcat
    WHERE fieldname NE lt_cell-col_id-fieldname
      AND no_out EQ space.
    l_fieldname = lt_fdcat-fieldname.
*    RETURN.
    EXIT.
  ENDLOOP.

* 커서를 임시 필드로 옮겨 놓음
  PERFORM alv_cl_set_current_cell_via_id
    USING
      p_alv_grid
      l_fieldname
      lt_cell-row_id-index.

* 커서를 해당 필드에 옮겨 놓음
  PERFORM alv_cl_set_current_cell_via_id
    USING
      p_alv_grid
      lt_cell-col_id-fieldname
      lt_cell-row_id-index.

ENDFORM.                    " ALV_CL_SET_TABLE_AFTER_SAVE
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_SELECTED_CELLS
*&---------------------------------------------------------------------*
FORM alv_cl_get_selected_cells
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
  CHANGING
    pt_cell TYPE lvc_t_cell.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->get_selected_cells
    IMPORTING
      et_cell = pt_cell.

ENDFORM.                    " ALV_CL_GET_SELECTED_CELLS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_NEW_OK_CODE
*&---------------------------------------------------------------------*
FORM alv_cl_set_new_ok_code
  USING
    VALUE(p_ok_code).
  DATA:
    l_rc TYPE i.

  CALL METHOD cl_gui_cfw=>set_new_ok_code
    EXPORTING
      new_code = p_ok_code
    IMPORTING
      rc       = l_rc.

ENDFORM.                    " ALV_CL_SET_NEW_OK_CODE
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_VISIBLE
*&---------------------------------------------------------------------*
FORM alv_cl_set_visible
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(p_visible).

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->set_visible
    EXPORTING
      visible           = p_visible
    EXCEPTIONS
      cntl_error        = 1
      cntl_system_error = 2
      OTHERS            = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
               WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.                    " ALV_CL_SET_VISIBLE
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_LAYOUT_INFO_GET
*&---------------------------------------------------------------------*
FORM alv_fc_layout_info_get
  CHANGING
    ps_alv_layout TYPE slis_layout_alv.

  CALL FUNCTION 'REUSE_ALV_GRID_LAYOUT_INFO_GET'
    IMPORTING
      es_layout = ps_alv_layout
*     ET_FIELDCAT               =
*     ET_SORT   =
*     ET_FILTER =
*     ES_GRID_SCROLL            =
*     ES_VARIANT                =
*     ET_MARKED_COLUMNS         =
*     ET_FILTERED_ENTRIES       =
*     ET_FIELDCAT_BACKEND       =
*     ES_PRINT  =
*   EXCEPTIONS
*     NO_INFOS  = 1
*     PROGRAM_ERROR             = 2
*     OTHERS    = 3
    .

ENDFORM.                    " ALV_FC_LAYOUT_INFO_GET
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_LAYOUT_INFO_SET
*&---------------------------------------------------------------------*
FORM alv_fc_layout_info_set
  USING
    VALUE(ps_alv_layout) TYPE slis_layout_alv.

  CALL FUNCTION 'REUSE_ALV_GRID_LAYOUT_INFO_SET'
    EXPORTING
      is_layout = ps_alv_layout
*     IT_FIELDCAT    =
*     IT_SORT   =
*     IT_FILTER =
*     IS_GRID_SCROLL =
*     IS_PRINT  =
    .

ENDFORM.                    " ALV_FC_LAYOUT_INFO_SET
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_REFRESH_DISPLAY
*&---------------------------------------------------------------------*
FORM alv_fc_refresh_display
  CHANGING
    ps_alv_layout TYPE slis_layout_alv
    ps_selfield TYPE slis_selfield.

* Layout 갱신
  PERFORM alv_fc_layout_info_set
    USING
      ps_alv_layout.

* List refresh
  ps_selfield-refresh = 'X'.
* Refresh 후 Cell 고정
  ps_selfield-col_stable = 'X'.
  ps_selfield-row_stable = 'X'.

ENDFORM.                    " ALV_FC_REFRESH_DISPLAY
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_GET_CELL_VALUE
*&---------------------------------------------------------------------*
FORM alv_cl_get_cell_value
  USING
    VALUE(pr_data_changed) TYPE REF TO cl_alv_changed_data_protocol
    VALUE(p_row_id)
    VALUE(p_fieldname)
  CHANGING
    p_value.

  CALL METHOD pr_data_changed->get_cell_value
    EXPORTING
      i_row_id    = p_row_id
      i_fieldname = p_fieldname
    IMPORTING
      e_value     = p_value.

ENDFORM.                    " ALV_CL_GET_CELL_VALUE
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_MODIFY_VALUE
*&---------------------------------------------------------------------*
FORM alv_cl_modify_value
  USING
    VALUE(pr_data_changed) TYPE REF TO cl_alv_changed_data_protocol
    VALUE(p_row_id)
    VALUE(ps_list)
    VALUE(p_fieldname).
  FIELD-SYMBOLS:
    <lfs_fieldvalue> TYPE any.

  ASSIGN COMPONENT p_fieldname OF STRUCTURE ps_list
    TO <lfs_fieldvalue>.

  CHECK sy-subrc EQ 0.

  CALL METHOD pr_data_changed->modify_cell
    EXPORTING
      i_row_id    = p_row_id
      i_fieldname = p_fieldname
      i_value     = <lfs_fieldvalue>.

ENDFORM.                    " ALV_CL_MODIFY_VALUE
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_MODIFY_CELL
*&---------------------------------------------------------------------*
FORM alv_cl_modify_cell
  USING
    VALUE(pr_data_changed) TYPE REF TO cl_alv_changed_data_protocol
    VALUE(p_row_id)
    VALUE(ps_list)
    VALUE(p_fieldname).
  FIELD-SYMBOLS:
    <lfs_fieldvalue> TYPE any.

  ASSIGN COMPONENT p_fieldname OF STRUCTURE ps_list
    TO <lfs_fieldvalue>.

  CHECK sy-subrc EQ 0.

  CALL METHOD pr_data_changed->modify_cell
    EXPORTING
      i_row_id    = p_row_id
      i_fieldname = p_fieldname
      i_value     = <lfs_fieldvalue>.

ENDFORM.                    " ALV_CL_MODIFY_CELL
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_MODIFY_STYLE
*&---------------------------------------------------------------------*
FORM alv_cl_modify_style
  USING
    VALUE(pr_data_changed) TYPE REF TO cl_alv_changed_data_protocol
    VALUE(p_row_id)
    VALUE(p_fieldname)
    VALUE(p_style).

  CALL METHOD pr_data_changed->modify_style
    EXPORTING
      i_row_id    = p_row_id
      i_fieldname = p_fieldname
      i_style     = p_style.

ENDFORM.                    " ALV_CL_MODIFY_STYLE
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_ONF4_MODIFY_CELL
*&---------------------------------------------------------------------*
FORM alv_cl_onf4_modify_cell
  TABLES
    pt_return STRUCTURE ddshretval
  USING
    ps_row_no TYPE lvc_s_roid
    pr_event_data TYPE REF TO cl_alv_event_data
    pt_bad_cells TYPE lvc_t_modi
    p_display.
  DATA:
    ls_modi TYPE lvc_s_modi.
  FIELD-SYMBOLS:
    <lfs_t_modi> TYPE lvc_t_modi.

  CHECK p_display EQ space.

* Werte dieser Tabelle werden #bernommen -> letzter Eintrag gewinnt
  ASSIGN pr_event_data->m_data->* TO <lfs_t_modi>.

  LOOP AT pt_return.

    ls_modi-fieldname = pt_return-retfield.
    ls_modi-row_id    = ps_row_no-row_id.
    ls_modi-value     = pt_return-fieldval.
    ls_modi-error     = space.
    ls_modi-tabix     = space.
    ls_modi-style     = space.
    ls_modi-style2    = space.
    ls_modi-style3    = space.
    ls_modi-style4    = space.

    APPEND ls_modi TO <lfs_t_modi>.
    CLEAR ls_modi.

    CLEAR:
      pt_return.
  ENDLOOP.

ENDFORM.                    " ALV_CL_ONF4_MODIFY_CELL
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_ADD_PROTOCOL_ENTRY
*&---------------------------------------------------------------------*
FORM alv_cl_add_protocol_entry
  USING
    VALUE(pr_data_changed) TYPE REF TO cl_alv_changed_data_protocol
    VALUE(p_msgid) TYPE symsgid
    VALUE(p_msgty) TYPE symsgty
    VALUE(p_msgno) TYPE symsgno
    VALUE(p_msgv1)
    VALUE(p_msgv2)
    VALUE(p_msgv3)
    VALUE(p_msgv4)
    VALUE(p_fieldname)
    VALUE(p_row_id).

  CALL METHOD pr_data_changed->add_protocol_entry
    EXPORTING
      i_msgid     = p_msgid
      i_msgty     = p_msgty
      i_msgno     = p_msgno
      i_msgv1     = p_msgv1
      i_msgv2     = p_msgv2
      i_msgv3     = p_msgv3
      i_msgv4     = p_msgv4
      i_fieldname = p_fieldname
      i_row_id    = p_row_id.

ENDFORM.                    " ALV_CL_ADD_PROTOCOL_ENTRY
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_APPEND_EXCLUDE_FUNCTION
*&---------------------------------------------------------------------*
FORM alv_cl_append_exclude_function
  TABLES
    pt_fcode
  USING
    VALUE(p_value).
  DATA:
    ls_exclude TYPE ui_func.

  ls_exclude = p_value.
  APPEND ls_exclude TO pt_fcode.

ENDFORM.                    " ALV_CL_APPEND_EXCLUDE_FUNCTION
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_APPEND_EXCLUDE_FCODE
*&---------------------------------------------------------------------*
FORM alv_cl_append_exclude_fcode
  USING
    pt_exfcd TYPE ui_functions
    VALUE(p_fcode).

  APPEND p_fcode TO pt_exfcd.

ENDFORM.                    " ALV_CL_APPEND_EXCLUDE_FCODE
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FILL_CELLSTYL
*&---------------------------------------------------------------------*
FORM alv_cl_fill_cellstyl
  USING
    pt_cellstyl TYPE lvc_t_styl
    VALUE(p_fieldname)
    VALUE(p_style).
  DATA:
    ls_cellstyl TYPE lvc_s_styl.

  ls_cellstyl-fieldname = p_fieldname.
  ls_cellstyl-style = p_style.

  INSERT ls_cellstyl INTO TABLE pt_cellstyl.

ENDFORM.                    " ALV_CL_FILL_CELLSTYL
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FILL_CELLSTYL_FIELDS
*&---------------------------------------------------------------------*
FORM alv_cl_fill_cellstyl_fields
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
    VALUE(p_keyflag)
    VALUE(p_style)
  CHANGING
    pt_cellstyl TYPE lvc_t_styl.
  DATA:
    ls_dfies TYPE zcca_s_dfies.

* Primary key field 이거나
* Non key field 중 입력불가필드가 아닌 경우만 적용함

  IF p_keyflag EQ zca01_x.
*   Primary key field인 경우
    LOOP AT pt_dfies INTO ls_dfies
      WHERE keyflag EQ zca01_x
        AND inp_disabled EQ space.
*     Style 설정
      PERFORM alv_cl_fill_cellstyl
        USING
          pt_cellstyl
          ls_dfies-fieldname
          p_style.

      CLEAR:
        ls_dfies.
    ENDLOOP.

  ELSE.
*   Non key field 중 입력불가필드가 아닌 경우
    LOOP AT pt_dfies INTO ls_dfies
      WHERE keyflag EQ space
        AND inp_disabled EQ space.
*     Style 설정
      PERFORM alv_cl_fill_cellstyl
        USING
          pt_cellstyl
          ls_dfies-fieldname
          p_style.

      CLEAR:
        ls_dfies.
    ENDLOOP.

  ENDIF.

ENDFORM.                    " ALV_CL_FILL_CELLSTYL_FIELDS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FILL_CELLSCOL
*&---------------------------------------------------------------------*
FORM alv_cl_fill_cellscol
  USING
    pt_cellscol TYPE lvc_t_scol
    VALUE(p_fname)
    VALUE(p_color)
    VALUE(p_intensive)
    VALUE(p_inverse).
  DATA:
    ls_cellscol TYPE lvc_s_scol.

  ls_cellscol-fname = p_fname.
  ls_cellscol-color-col = p_color.
  ls_cellscol-color-int = p_intensive.
  ls_cellscol-color-inv = p_inverse.

  INSERT ls_cellscol INTO TABLE pt_cellscol.

ENDFORM.                    " ALV_CL_FILL_CELLSCOL
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_CURRENT_CELL_VIA_ID
*&---------------------------------------------------------------------*
FORM alv_cl_set_current_cell_via_id
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(p_col_name)
    VALUE(p_row_index).

  CHECK p_alv_grid IS NOT INITIAL.

  DATA:
    ls_row_id    TYPE lvc_s_row,
    ls_column_id TYPE lvc_s_col.

* 커서가 위치할 필드명을 넣는다.
  ls_column_id-fieldname = p_col_name.
* 커서가 위치할 INDEX를 넣는다.
  ls_row_id-index = p_row_index.

  CALL METHOD p_alv_grid->set_current_cell_via_id
    EXPORTING
      is_row_id    = ls_row_id
      is_column_id = ls_column_id.
*      IS_ROW_NO    = P_ROW_NO.

ENDFORM.                    " ALV_CL_SET_CURRENT_CELL_VIA_ID
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SHIFT_CURR_CELL_VIA_ID
*&---------------------------------------------------------------------*
FORM alv_cl_shift_curr_cell_via_id
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.
  DATA:
    ls_row_id TYPE lvc_s_row,
    ls_col_id TYPE lvc_s_col.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->get_current_cell
    IMPORTING
*     E_ROW     = L_ROW
*     E_VALUE   = L_VALUE
*     E_COL     = L_COL
      es_row_id = ls_row_id
      es_col_id = ls_col_id.
*      ES_ROW_NO = LS_ROW_NO.

* Dummy 필드명
  ls_col_id-fieldname = ' '.

  CALL METHOD p_alv_grid->set_current_cell_via_id
    EXPORTING
      is_row_id    = ls_row_id
      is_column_id = ls_col_id.
*      IS_ROW_NO    = P_ROW_NO.

ENDFORM.                    " ALV_CL_SHIFT_CURR_CELL_VIA_ID
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_APPEND_SORT
*&---------------------------------------------------------------------*
FORM alv_cl_append_sort
  TABLES
    pt_sort TYPE lvc_t_sort
  USING
    VALUE(p_fieldname) TYPE lvc_fname
    VALUE(p_up) TYPE char1
    VALUE(p_down) TYPE char1
    VALUE(p_subtot) TYPE slis_dosub.
  STATICS:
    lst_spos TYPE slis_spos.

  IF pt_sort[] IS INITIAL.
    CLEAR lst_spos.
  ENDIF.

  pt_sort-spos =                       "정렬 순서
    lst_spos =
    lst_spos + '1'.
  pt_sort-fieldname = p_fieldname.     "필드 이름
  pt_sort-up = p_up.                   "오름차순 정렬
  pt_sort-down = p_down.               "내림차순 정렬
  pt_sort-subtot = p_subtot.           "소계 여부

  APPEND pt_sort.
  CLEAR pt_sort.

ENDFORM.                    " ALV_CL_APPEND_SORT
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_APPEND_SORT
*&---------------------------------------------------------------------*
FORM alv_fc_append_sort
  TABLES
    pt_sort TYPE slis_t_sortinfo_alv
  USING
    VALUE(p_fieldname) TYPE slis_fieldname
    VALUE(p_up) TYPE slis_soup
    VALUE(p_down) TYPE slis_sodn
    VALUE(p_subtot) TYPE slis_dosub.
  STATICS:
    lst_spos TYPE slis_spos.

  IF pt_sort[] IS INITIAL.
    CLEAR lst_spos.
  ENDIF.

  pt_sort-spos =                       "정렬 순서
    lst_spos =
    lst_spos + '1'.
  pt_sort-fieldname = p_fieldname.     "필드 이름
  pt_sort-up = p_up.                   "오름차순 정렬
  pt_sort-down = p_down.               "내림차순 정렬
  pt_sort-subtot = p_subtot.           "소계 여부

  APPEND pt_sort.
  CLEAR pt_sort.

ENDFORM.                    " ALV_FC_APPEND_SORT
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_APPEND_EVENT_EXIT
*&---------------------------------------------------------------------*
FORM alv_fc_append_event_exit
  TABLES
    pt_event_exit TYPE slis_t_event_exit
  USING
    VALUE(p_ucomm) TYPE sy-ucomm
    VALUE(p_before)
    VALUE(p_after).

  pt_event_exit-ucomm  = p_ucomm.
  pt_event_exit-before = p_before.
  pt_event_exit-after  = p_after.

  APPEND pt_event_exit.
  CLEAR pt_event_exit.

ENDFORM.                    " ALV_FC_APPEND_EVENT_EXIT
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FIELDCAT_SET_CHECKBOX
*&---------------------------------------------------------------------*
FORM alv_cl_fieldcat_set_checkbox
  CHANGING
    ps_fcat TYPE lvc_s_fcat.

  CHECK ps_fcat-datatype EQ 'CHAR' AND
        ps_fcat-dd_outlen EQ zca01_1.

* 알고 있는 Checkbox용 Domain을 사용하는 경우
  IF ps_fcat-domname EQ 'zccaCHARX' OR
     ps_fcat-domname EQ 'XCHAR' OR
     ps_fcat-domname EQ 'XFELD' OR
     ps_fcat-domname EQ 'CHAR1_X' OR
     ps_fcat-domname EQ 'FLAG'.
    ps_fcat-checkbox = zca01_x.
    EXIT.
  ENDIF.

* Domain의 고정값을 읽어서 해당 고정값이
* 'X'와 ' '로만 구성되어있으면 checkbox로 설정한다.
  DATA:
    lt_dd07v LIKE dd07v OCCURS 0.

  CALL FUNCTION 'DDUT_DOMVALUES_GET'
    EXPORTING
      name      = ps_fcat-domname
      langu     = ' '
    TABLES
      dd07v_tab = lt_dd07v
    EXCEPTIONS
      OTHERS    = 2.

  CHECK lines( lt_dd07v ) EQ 2.

  READ TABLE lt_dd07v
    WITH KEY
      domvalue_l = ' '
      domvalue_h = ' '
    TRANSPORTING NO FIELDS.

  CHECK sy-subrc EQ 0.

  READ TABLE lt_dd07v
    WITH KEY
      domvalue_l = 'X'
      domvalue_h = ' '
       TRANSPORTING NO FIELDS.

  CHECK sy-subrc EQ 0.

  ps_fcat-checkbox = zca01_x.

ENDFORM.                    " ALV_CL_FIELDCAT_SET_CHECKBOX
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_FIELDCAT_SET_CHECKBOX
*&---------------------------------------------------------------------*
FORM alv_fc_fieldcat_set_checkbox
  CHANGING
    ps_fieldcat TYPE slis_fieldcat_alv.
  CHECK ps_fieldcat-datatype EQ 'CHAR' AND
        ps_fieldcat-ddic_outputlen EQ zca01_1.
  DATA:
    l_domname TYPE dd03l-domname.

* 도메인
  SELECT SINGLE
    domname
    FROM dd03l
    INTO l_domname
    WHERE tabname   EQ ps_fieldcat-ref_tabname
      AND fieldname EQ ps_fieldcat-fieldname
      AND as4local  EQ zca01_a
      AND as4vers   EQ zca01_0.
  CHECK sy-subrc EQ 0.

* 알고 있는 Checkbox용 Domain을 사용하는 경우
  IF l_domname EQ 'zccaCHARX' OR
     l_domname EQ 'XCHAR' OR
     l_domname EQ 'XFELD' OR
     l_domname EQ 'CHAR1_X' OR
     l_domname EQ 'FLAG'.
    ps_fieldcat-checkbox = zca01_x.
    EXIT.
  ENDIF.

* Domain의 고정값을 읽어서 해당 고정값이
* 'X'와 ' '로만 구성되어있으면 checkbox로 설정한다.
  DATA:
    lt_dd07v LIKE dd07v OCCURS 0.

  CALL FUNCTION 'DDUT_DOMVALUES_GET'
    EXPORTING
      name      = l_domname
      langu     = ' '
    TABLES
      dd07v_tab = lt_dd07v
    EXCEPTIONS
      OTHERS    = 2.

  CHECK lines( lt_dd07v ) EQ 2.

  READ TABLE lt_dd07v
    WITH KEY
      domvalue_l = ' '
      domvalue_h = ' '
    TRANSPORTING NO FIELDS.

  CHECK sy-subrc EQ 0.

  READ TABLE lt_dd07v
    WITH KEY
      domvalue_l = 'X'
      domvalue_h = ' '
       TRANSPORTING NO FIELDS.

  CHECK sy-subrc EQ 0.

  ps_fieldcat-checkbox = zca01_x.

ENDFORM.                    " ALV_FC_FIELDCAT_SET_CHECKBOX
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FIELDCAT_SET_JUST_C
*&---------------------------------------------------------------------*
FORM alv_cl_fieldcat_set_just_c
  CHANGING
    ps_fcat TYPE lvc_s_fcat.

*------------------------------------*
* 공통
*------------------------------------*
  CHECK ps_fcat-domname EQ 'ZDSTATU' OR               "상태
        ps_fcat-domname EQ 'DATUM' OR                 "일자
        ps_fcat-domname EQ 'UZEIT' OR                 "시간
        ps_fcat-domname EQ 'zccaSTATU' OR              "상태
        ps_fcat-domname EQ 'zccaRETCD' OR              "리턴코드
        ps_fcat-domname EQ 'LAND1' OR                 "국가키
*------------------------------------*
* FI
*------------------------------------*
        ps_fcat-domname EQ 'BUKRS' OR                 "회사코드
        ps_fcat-domname EQ 'GJAHR' OR                 "회계연도
        ps_fcat-domname EQ 'BANKL' OR                 "은행번호
        ps_fcat-domname EQ 'BANKK' OR                 "은행키
        ps_fcat-domname EQ 'HBKID' OR                 "거래은행 단축키
*------------------------------------*
* MM, PP
*------------------------------------*
        ps_fcat-domname EQ 'ZEMEMO' OR                "비고
        ps_fcat-domname EQ 'SHKZG' OR                 "SHKZG
        ps_fcat-domname EQ 'BSCHL' OR                 "전기 키
        ps_fcat-domname EQ 'UMSKZ' OR                 "특별 G/L 지시자
        ps_fcat-domname EQ 'RMVCT' OR                 "거래 유형
        ps_fcat-domname EQ 'WERKS' OR                 "플랜트
        ps_fcat-domname EQ 'SPART' OR                 "제품군
        ps_fcat-domname EQ 'MTART' OR                 "자재유형
        ps_fcat-domname EQ 'MATKL' OR                 "자재그룹
        ps_fcat-domname EQ 'MMSTA' OR                 "자재상태
        ps_fcat-domname EQ 'ZZDMEGRD' OR              "의료기기등급
        ps_fcat-domname EQ 'TEMPB' OR                 "온도
        ps_fcat-domname EQ 'EBELN' OR                 "구매문서번호
        ps_fcat-domname EQ 'BANFN' OR                 "구매 요청 번호
        ps_fcat-domname EQ 'EKGRP' OR                 "구매그룹
        ps_fcat-domname EQ 'DISMM' OR                 "MRP유형
        ps_fcat-domname EQ 'DISLS' OR                 "로트크기결정 절차
        ps_fcat-domname EQ 'STLAN' OR                 "BOM 용도
        ps_fcat-domname EQ 'ALTNR' OR                 "대체
        ps_fcat-domname EQ 'STLST' OR                 "BOM 상태
        ps_fcat-domname EQ 'POSTP' OR                 "품목 범주
        ps_fcat-domname EQ 'ZDCLS01' OR               "수불구분
        ps_fcat-domname EQ 'BSTAUS' OR                "물류정보시스템의 재고값
        ps_fcat-domname EQ 'BWART' OR                 "이동유형
        ps_fcat-domname EQ 'VKORG' OR                 "영업조직
        ps_fcat-domname EQ 'VTWEG' OR                 "유통경로
        ps_fcat-domname EQ 'MVGR1' OR                 "자재그룹 1
        ps_fcat-domname EQ 'MVGR2' OR                 "자재그룹 2
        ps_fcat-domname EQ 'MVGR3' OR                 "자재그룹 3
        ps_fcat-domname EQ 'MVGR4' OR                 "자재그룹 4
        ps_fcat-domname EQ 'MVGR5' OR                 "자재그룹 5
        ps_fcat-domname EQ 'LICHN'.                   "공급업체 배치 번호

  ps_fcat-just = 'C'.

ENDFORM.                    " ALV_CL_FIELDCAT_SET_JUST_C
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_FIELDCAT_JUST_C
*&---------------------------------------------------------------------*
FORM alv_fc_fieldcat_just_c
  CHANGING
    ps_fieldcat TYPE slis_fieldcat_alv.
  DATA:
   l_domname TYPE dd03l-domname.

  CHECK ps_fieldcat-datatype EQ 'CHAR' OR
        ps_fieldcat-datatype EQ 'NUMC' OR
        ps_fieldcat-datatype EQ 'DATS' OR
        ps_fieldcat-datatype EQ 'TIMS'.

* 도메인
  SELECT SINGLE
    domname
    FROM dd03l
    INTO l_domname
    WHERE tabname   EQ ps_fieldcat-ref_tabname
      AND fieldname EQ ps_fieldcat-fieldname
      AND as4local  EQ zca01_a
      AND as4vers   EQ zca01_0.
  CHECK sy-subrc EQ 0.

*------------------------------------*
* 공통
*------------------------------------*
  CHECK l_domname EQ 'ZDSTATU' OR               "상태
        l_domname EQ 'DATUM' OR                 "일자
        l_domname EQ 'UZEIT' OR                 "시간
        l_domname EQ 'zccaSTATU' OR              "상태
        l_domname EQ 'zccaRETCD' OR              "리턴코드
        l_domname EQ 'LAND1' OR                 "국가키
*------------------------------------*
* FI
*------------------------------------*
        l_domname EQ 'BUKRS' OR                 "회사코드
        l_domname EQ 'GJAHR' OR                 "회계연도
        l_domname EQ 'BANKL' OR                 "은행번호
        l_domname EQ 'BANKK' OR                 "은행키
        l_domname EQ 'HBKID' OR                 "거래은행 단축키
*------------------------------------*
* MM, PP
*------------------------------------*
        l_domname EQ 'ZEMEMO' OR                "비고
        l_domname EQ 'SHKZG' OR                 "SHKZG
        l_domname EQ 'BSCHL' OR                 "전기 키
        l_domname EQ 'UMSKZ' OR                 "특별 G/L 지시자
        l_domname EQ 'RMVCT' OR                 "거래 유형
        l_domname EQ 'WERKS' OR                 "플랜트
        l_domname EQ 'SPART' OR                 "제품군
        l_domname EQ 'MTART' OR                 "자재유형
        l_domname EQ 'MATKL' OR                 "자재그룹
        l_domname EQ 'MMSTA' OR                 "자재상태
        l_domname EQ 'ZZDMEGRD' OR              "의료기기등급
        l_domname EQ 'TEMPB' OR                 "온도
        l_domname EQ 'EBELN' OR                 "구매문서번호
        l_domname EQ 'BANFN' OR                 "구매 요청 번호
        l_domname EQ 'EKGRP' OR                 "구매그룹
        l_domname EQ 'DISMM' OR                 "MRP유형
        l_domname EQ 'DISLS' OR                 "로트크기결정 절차
        l_domname EQ 'STLAN' OR                 "BOM 용도
        l_domname EQ 'ALTNR' OR                 "대체
        l_domname EQ 'STLST' OR                 "BOM 상태
        l_domname EQ 'POSTP' OR                 "품목 범주
        l_domname EQ 'ZDCLS01' OR               "수불구분
        l_domname EQ 'BSTAUS' OR                "물류정보시스템의 재고값
        l_domname EQ 'BWART' OR                 "이동유형
        l_domname EQ 'VKORG' OR                 "영업조직
        l_domname EQ 'VTWEG' OR                 "유통경로
        l_domname EQ 'MVGR1' OR                 "자재그룹 1
        l_domname EQ 'MVGR2' OR                 "자재그룹 2
        l_domname EQ 'MVGR3' OR                 "자재그룹 3
        l_domname EQ 'MVGR4' OR                 "자재그룹 4
        l_domname EQ 'MVGR5' OR                 "자재그룹 5
        l_domname EQ 'LICHN'.                   "공급업체 배치번호

  ps_fieldcat-just = 'C'.

ENDFORM.                    " ALV_FC_FIELDCAT_JUST_C
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_FIELDCAT_SET_FIELDTEXT
*&---------------------------------------------------------------------*
FORM alv_cl_fieldcat_set_fieldtext
  CHANGING
    ps_fcat TYPE lvc_s_fcat.
  DATA:
    l_tabname    TYPE ddobjname,
    l_lfieldname TYPE dfies-lfieldname,
    ls_dfies     TYPE dfies.

* 구조-필드의 속성
  l_tabname = ps_fcat-tabname.
  l_lfieldname = ps_fcat-fieldname.

  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      tabname        = l_tabname
*     FIELDNAME      = L_FIELDNAME
      langu          = sy-langu
      lfieldname     = l_lfieldname
    IMPORTING
*     X030L_WA       =
*     DDOBJTYPE      =
      dfies_wa       = ls_dfies
*     LINES_DESCR    =
*    TABLES
*     DFIES_TAB      = LT_DFIES
*     FIXED_VALUES   = LT_FIXED_VALUES
    EXCEPTIONS
      not_found      = 1
      internal_error = 2
      OTHERS         = 3.

  CHECK sy-subrc EQ 0 AND
        ls_dfies-fieldtext IS NOT INITIAL.

* Data element를 사용하지 않은 경우 필드내역을 라벨값 등에 넣어줌
  IF ps_fcat-reptext IS INITIAL AND
     ps_fcat-scrtext_s IS INITIAL AND
     ps_fcat-scrtext_m IS INITIAL AND
     ps_fcat-scrtext_l IS INITIAL.
    ps_fcat-scrtext_s =
    ps_fcat-scrtext_m =
    ps_fcat-coltext   =
    ps_fcat-scrtext_l =
    ps_fcat-seltext   =
    ps_fcat-reptext   = ls_dfies-fieldtext.
    RETURN.
  ENDIF.

* Data element를 사용한 경우라도 라벨 중 값이 없는 곳에
* 필드내역을 넣어줌
  IF ps_fcat-reptext IS INITIAL.
    ps_fcat-reptext = ls_dfies-fieldtext.
  ENDIF.

  IF ps_fcat-scrtext_s IS INITIAL.
    ps_fcat-scrtext_s = ls_dfies-fieldtext.
  ENDIF.

  IF ps_fcat-scrtext_m IS INITIAL.
    ps_fcat-scrtext_m = ls_dfies-fieldtext.
  ENDIF.

  IF ps_fcat-scrtext_l IS INITIAL.
    ps_fcat-scrtext_l = ls_dfies-fieldtext.
  ENDIF.

  ps_fcat-coltext =
  ps_fcat-seltext = ls_dfies-fieldtext.

ENDFORM.                    " ALV_CL_FIELDCAT_SET_FIELDTEXT
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_FIELDCAT_SET_FIELDTEXT
*&---------------------------------------------------------------------*
FORM alv_fc_fieldcat_set_fieldtext
  CHANGING
    ps_fieldcat TYPE slis_fieldcat_alv.
  DATA:
    l_tabname    TYPE ddobjname,
    l_lfieldname TYPE dfies-lfieldname,
    ls_dfies     TYPE dfies.

* 구조-필드의 속성
  l_tabname = ps_fieldcat-tabname.
  l_lfieldname = ps_fieldcat-fieldname.

  CALL FUNCTION 'DDIF_FIELDINFO_GET'
    EXPORTING
      tabname        = l_tabname
*     FIELDNAME      = L_FIELDNAME
      langu          = sy-langu
      lfieldname     = l_lfieldname
    IMPORTING
*     X030L_WA       =
*     DDOBJTYPE      =
      dfies_wa       = ls_dfies
*     LINES_DESCR    =
*    TABLES
*     DFIES_TAB      = LT_DFIES
*     FIXED_VALUES   = LT_FIXED_VALUES
    EXCEPTIONS
      not_found      = 1
      internal_error = 2
      OTHERS         = 3.

  CHECK sy-subrc EQ 0 AND
        ls_dfies-fieldtext IS NOT INITIAL.

  ps_fieldcat-seltext_s =
  ps_fieldcat-reptext_ddic =
  ps_fieldcat-seltext_m =
  ps_fieldcat-seltext_l = ls_dfies-fieldtext.

ENDFORM.                    " ALV_FC_FIELDCAT_SET_FIELDTEXT
*&---------------------------------------------------------------------*
*&      Form  ALV_CHECK_OR_UNCHECK_MARK
*&---------------------------------------------------------------------*
FORM alv_check_or_uncheck_mark
  TABLES
    pt_list
  USING
    VALUE(p_fieldname)
    VALUE(p_tabix).
  FIELD-SYMBOLS:
    <lfs_s_list>    TYPE any,
    <lfs_fieldname> TYPE any.

  READ TABLE pt_list
    ASSIGNING <lfs_s_list>
    INDEX p_tabix.
  IF sy-subrc EQ 0.
    ASSIGN COMPONENT
      p_fieldname OF STRUCTURE <lfs_s_list>
      TO <lfs_fieldname>.

    IF <lfs_fieldname> EQ zca01_x.
      <lfs_fieldname> = space.
    ELSE.
      <lfs_fieldname> = zca01_x.
    ENDIF.
  ENDIF.

ENDFORM.                    " ALV_CHECK_OR_UNCHECK_MARK
*&---------------------------------------------------------------------*
*&      Form  ALV_SELECT_OR_DESELECT_ROWS
*&---------------------------------------------------------------------*
FORM alv_select_or_deselect_rows
  TABLES
    pt_list
  USING
    VALUE(p_ucomm) TYPE sy-ucomm
    VALUE(p_fieldname).
  DATA:
    l_tabix    TYPE sy-tabix,
    l_fr_tabix TYPE sy-tabix,
    l_to_tabix TYPE sy-tabix.
  FIELD-SYMBOLS:
    <lfs_s_list>    TYPE any,
    <lfs_fieldname> TYPE any.

  CASE p_ucomm.

    WHEN 'SALL'.  "전체선택
      LOOP AT pt_list
        ASSIGNING <lfs_s_list>.

        ASSIGN COMPONENT
          p_fieldname OF STRUCTURE <lfs_s_list>
          TO <lfs_fieldname>.

*       PT_LIST의 행 값이 MODIFY됨
        <lfs_fieldname> = zca01_x.

      ENDLOOP.

    WHEN 'SBLO'.  "블럭선택
      READ TABLE pt_list
        ASSIGNING <lfs_s_list>
        WITH KEY
          (p_fieldname) = zca01_x.
      IF sy-subrc EQ 0.
        l_fr_tabix = sy-tabix.

        l_tabix = l_fr_tabix + 1.

        LOOP AT pt_list
          ASSIGNING <lfs_s_list>
          FROM l_tabix.

          ASSIGN COMPONENT
            p_fieldname OF STRUCTURE <lfs_s_list>
            TO <lfs_fieldname>.

          IF <lfs_fieldname> EQ zca01_x.
            l_to_tabix = sy-tabix.
          ENDIF.

        ENDLOOP.

        IF l_to_tabix GT l_fr_tabix.
          LOOP AT pt_list
            ASSIGNING <lfs_s_list>
            FROM l_fr_tabix
            TO   l_to_tabix.

            ASSIGN COMPONENT
              p_fieldname OF STRUCTURE <lfs_s_list>
              TO <lfs_fieldname>.

*           PT_LIST의 행 값이 MODIFY됨
            <lfs_fieldname> = zca01_x.

          ENDLOOP.

        ENDIF.

      ENDIF.

    WHEN 'DALL'.  "전체선택해제
      LOOP AT pt_list
        ASSIGNING <lfs_s_list>.

        ASSIGN COMPONENT
          p_fieldname OF STRUCTURE <lfs_s_list> TO <lfs_fieldname>.

*       PT_LIST의 행 값이 MODIFY됨
        <lfs_fieldname> = space.

      ENDLOOP.

  ENDCASE.

ENDFORM.                    " ALV_SELECT_OR_DESELECT_ROWS
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_FILL_CELLSCOL
*&---------------------------------------------------------------------*
FORM alv_fc_fill_cellscol
  USING
    pt_cellscol TYPE lvc_t_scol
    VALUE(p_fname)
    VALUE(p_col)
    VALUE(p_int)
    VALUE(p_inv).
  DATA:
    ls_cellscol TYPE lvc_s_scol.

  ls_cellscol-fname = p_fname.
  ls_cellscol-color-col = p_col.
  ls_cellscol-color-int = p_int.
  ls_cellscol-color-inv = p_inv.
  ls_cellscol-nokeycol  = ' '.

  INSERT ls_cellscol INTO TABLE pt_cellscol.

ENDFORM.                    " ALV_FC_FILL_CELLSCOL
*&---------------------------------------------------------------------*
*&      Form  ALV_SET_SELECTED_ROWS_FOR_BOX
*&---------------------------------------------------------------------*
FORM alv_set_selected_rows_for_box
  TABLES
    pt_list
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(p_box_fname).

  CHECK p_box_fname IS NOT INITIAL.

  DATA:
    l_tabix      TYPE sy-tabix,
    lt_rows      TYPE lvc_t_row,
    ls_rows      TYPE lvc_s_row,
    lt_dyn_where TYPE zca01_t_dyn_sel WITH HEADER LINE.

  CONCATENATE
    p_box_fname
    'EQ ''X'''
    INTO lt_dyn_where SEPARATED BY space.
  APPEND lt_dyn_where.
  CLEAR lt_dyn_where.

* 선택행
  LOOP AT pt_list
    TRANSPORTING NO FIELDS
    WHERE (lt_dyn_where).
    l_tabix = sy-tabix.
    ls_rows-index = l_tabix.
    APPEND ls_rows TO lt_rows.
  ENDLOOP.

* 선택행 표시
  PERFORM alv_cl_set_selected_rows
    TABLES
      lt_rows
    USING
      p_alv_grid.

ENDFORM.                    " ALV_SET_SELECTED_ROWS_FOR_BOX
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_SELECTED_ROWS
*&---------------------------------------------------------------------*
FORM alv_cl_set_selected_rows
  TABLES
    pt_rows TYPE lvc_t_row
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.

  CHECK p_alv_grid IS NOT INITIAL.

  CALL METHOD p_alv_grid->set_selected_rows
    EXPORTING
      it_index_rows = pt_rows[].
*     IT_ROW_NO                = PT_ROW_NO[]
*     IS_KEEP_OTHER_SELECTIONS =

ENDFORM.                    " ALV_CL_SET_SELECTED_ROWS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_SELECT_ALL_ROWS
*&---------------------------------------------------------------------*
FORM alv_cl_set_select_all_rows
  TABLES
    pt_list
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.

  CHECK p_alv_grid IS NOT INITIAL.

  DATA:
    l_tabix TYPE sy-tabix,
    lt_rows TYPE lvc_t_row,
    ls_rows TYPE lvc_s_row.

* 선택행
  LOOP AT pt_list.
    l_tabix = sy-tabix.
    ls_rows-index = l_tabix.
    APPEND ls_rows TO lt_rows.
  ENDLOOP.

* 선택행 표시
  PERFORM alv_cl_set_selected_rows
    TABLES
      lt_rows
    USING
      p_alv_grid.

ENDFORM.                    " ALV_CL_SET_SELECT_ALL_ROWS
*&---------------------------------------------------------------------*
*&      Form  ALV_GET_SELECTED_ROWS_FOR_BOX
*&---------------------------------------------------------------------*
FORM alv_get_selected_rows_for_box
  TABLES
    pt_list
  USING
    VALUE(p_ucomm) TYPE sy-ucomm
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid
    VALUE(p_box_fname).

  CHECK p_box_fname IS NOT INITIAL.

  DATA:
    l_tabix      TYPE sy-tabix,
    l_fr_tabix   TYPE sy-tabix,
    l_to_tabix   TYPE sy-tabix,
    lt_rows      TYPE lvc_t_row,
    ls_rows      TYPE lvc_s_row,
    l_ucomm      TYPE sy-ucomm,
    l_sel_lines  TYPE i,
    l_tab_lines  TYPE i,
    lt_dyn_where TYPE zca01_t_dyn_sel WITH HEADER LINE.
  FIELD-SYMBOLS:
    <lfs_box> TYPE any.

* 선택행이나 셀
  PERFORM alv_cl_get_selected_rows
    TABLES
      lt_rows
    USING
      p_alv_grid.

  DELETE lt_rows WHERE rowtype NE space.
  SORT lt_rows BY
    index.

  ASSIGN COMPONENT p_box_fname OF STRUCTURE pt_list
    TO <lfs_box>.

* check
  IF p_ucomm EQ '&ALL' OR  "전체선택
     p_ucomm EQ '&SAL' OR  "전체선택해제
     p_ucomm EQ 'SALL' OR  "전체선택
     p_ucomm EQ 'DALL' OR  "전체선택해제
     p_ucomm EQ 'SBLO'.    "블럭선택
    l_ucomm = p_ucomm.
  ELSE.
    DESCRIBE TABLE lt_rows LINES l_sel_lines.
    DESCRIBE TABLE pt_list LINES l_tab_lines.
    IF l_sel_lines EQ 0.
      l_ucomm = '&SAL'.
    ELSEIF l_sel_lines EQ l_tab_lines.
      l_ucomm = '&ALL'.
    ENDIF.
  ENDIF.
* set/unset <box> of all items
  IF l_ucomm EQ '&ALL' OR  "전체선택
     l_ucomm EQ '&SAL' OR  "전체선택해제
     l_ucomm EQ 'SALL' OR  "전체선택
     l_ucomm EQ 'DALL' OR  "전체선택해제
     p_ucomm EQ 'SBLO'.    "블럭선택
    CASE l_ucomm.
      WHEN '&ALL'   "전체선택
        OR 'SALL'.
        CONCATENATE
          p_box_fname
          'EQ '' '''
          INTO lt_dyn_where SEPARATED BY space.
        APPEND lt_dyn_where.
        CLEAR lt_dyn_where.

        <lfs_box> = 'X'.
        MODIFY pt_list
          TRANSPORTING
            (p_box_fname)
          WHERE (lt_dyn_where).
        CLEAR pt_list.

      WHEN '&SAL'   "전체선택해제
        OR 'DALL'.
        CONCATENATE
          p_box_fname
          'EQ ''X'''
          INTO lt_dyn_where SEPARATED BY space.
        APPEND lt_dyn_where.
        CLEAR lt_dyn_where.

        <lfs_box> = ' '.
        MODIFY pt_list
          TRANSPORTING
            (p_box_fname)
          WHERE (lt_dyn_where).
        CLEAR lt_dyn_where.

      WHEN 'SBLO'.    "블럭선택
        CONCATENATE
          p_box_fname
          'EQ ''X'''
          INTO lt_dyn_where SEPARATED BY space.
        APPEND lt_dyn_where.
        CLEAR lt_dyn_where.
*       delete all existing marks of <box>
        <lfs_box> = ' '.
        MODIFY pt_list
          TRANSPORTING
            (p_box_fname)
          WHERE (lt_dyn_where).
        CLEAR pt_list.

        LOOP AT lt_rows INTO ls_rows.
          IF l_fr_tabix IS INITIAL.
            l_fr_tabix = ls_rows-index.
          ENDIF.
          l_to_tabix = ls_rows-index.
        ENDLOOP.

        LOOP AT pt_list
          FROM l_fr_tabix
          TO   l_to_tabix.
          l_tabix = sy-tabix.
          <lfs_box> = 'X'.
          MODIFY pt_list INDEX l_tabix
            TRANSPORTING
              (p_box_fname).
          CLEAR pt_list.
        ENDLOOP.

    ENDCASE.
  ELSE.
*   delete all existing marks of <box>
    CONCATENATE
      p_box_fname
      'EQ ''X'''
      INTO lt_dyn_where SEPARATED BY space.
    APPEND lt_dyn_where.
    CLEAR lt_dyn_where.

    <lfs_box> = ' '.
    MODIFY pt_list
      TRANSPORTING
        (p_box_fname)
      WHERE (lt_dyn_where).
    CLEAR pt_list.

*   insert new marks in <box>
    LOOP AT lt_rows INTO ls_rows.
      READ TABLE pt_list INDEX ls_rows.
      IF sy-subrc EQ 0.
        <lfs_box> = 'X'.
        MODIFY pt_list INDEX ls_rows-index
          TRANSPORTING
            (p_box_fname).
        CLEAR pt_list.
      ENDIF.
    ENDLOOP.
  ENDIF.

ENDFORM.                    " ALV_GET_SELECTED_ROWS_FOR_BOX
*&---------------------------------------------------------------------*
*&      Form  ALV_INIT_LIST_STATU
*&---------------------------------------------------------------------*
FORM alv_init_list_statu
  TABLES
    pt_list.
  DATA:
    lt_dyn_where TYPE zca01_t_dyn_sel.
  FIELD-SYMBOLS:
    <lfs_statu>      TYPE zcestatu,
    <lfs_statu_icon> TYPE zcestatu_icon,
    <lfs_statu_msg>  TYPE zcestatu_msg.

* 실행상태 관련 필드 필드심볼 지정
  ASSIGN COMPONENT
    'STATU' OF STRUCTURE pt_list TO <lfs_statu>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_ICON' OF STRUCTURE pt_list TO <lfs_statu_icon>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_MSG' OF STRUCTURE pt_list TO <lfs_statu_msg>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* 실행상태 값이 있는 건 확인
  APPEND 'STATU NE SPACE' TO lt_dyn_where.

  LOOP AT pt_list
    WHERE (lt_dyn_where).
    EXIT.
  ENDLOOP.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  CLEAR:
    <lfs_statu>,
    <lfs_statu_icon>,
    <lfs_statu_msg>.

  PERFORM icon_create_for_statu(zccaa10)
    USING
      <lfs_statu>
    CHANGING
      <lfs_statu_icon>.

* 실행상태 값이 있는 건만 초기화
  MODIFY pt_list
    TRANSPORTING
      ('STATU')
      ('STATU_ICON')
      ('STATU_MSG')
    WHERE (lt_dyn_where).

ENDFORM.                    " ALV_INIT_LIST_STATU
*&---------------------------------------------------------------------*
*&      Form  ALV_INIT_LIST_STATU_X
*&---------------------------------------------------------------------*
FORM alv_init_list_statu_x
  TABLES
    pt_list.
  DATA:
    lt_dyn_where TYPE zca01_t_dyn_sel.
  FIELD-SYMBOLS:
    <lfs_statu>      TYPE zcestatu,
    <lfs_statu_icon> TYPE zcestatu_icon,
    <lfs_statu_msg>  TYPE zcestatu_msg.

* 실행상태 관련 필드 필드심볼 지정
  ASSIGN COMPONENT
    'STATU' OF STRUCTURE pt_list TO <lfs_statu>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_ICON' OF STRUCTURE pt_list TO <lfs_statu_icon>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.
  ASSIGN COMPONENT
    'STATU_MSG' OF STRUCTURE pt_list TO <lfs_statu_msg>.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

* 실행상태 값이 있는 건 확인
  APPEND 'STATU NE SPACE' TO lt_dyn_where.
  APPEND 'AND STATU NE ''S''' TO lt_dyn_where.

  LOOP AT pt_list
    WHERE (lt_dyn_where).
    EXIT.
  ENDLOOP.
  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  CLEAR:
    <lfs_statu>,
    <lfs_statu_icon>,
    <lfs_statu_msg>.

  PERFORM icon_create_for_statu(zccaa10)
    USING
      <lfs_statu>
    CHANGING
      <lfs_statu_icon>.

* 실행상태 값이 있는 건만 초기화
  MODIFY pt_list
    TRANSPORTING
      ('STATU')
      ('STATU_ICON')
      ('STATU_MSG')
    WHERE (lt_dyn_where).

ENDFORM.                    " ALV_INIT_LIST_STATU_X
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_BUILD_FIELDCATALOG
*&---------------------------------------------------------------------*
FORM alv_fc_build_fieldcatalog
  TABLES
    pt_fieldcat TYPE slis_t_fieldcat_alv
  USING
    VALUE(p_gubun)
    VALUE(p_fieldcat_name)
    VALUE(p_fieldcat_value).
  DATA:
    l_fieldcat_name TYPE char060.
  FIELD-SYMBOLS:
    <lfs_fieldcat_name>.
  STATICS:
    st_col_pos TYPE slis_fieldcat_alv-col_pos.

* Field catalogue 이름 및 값 지정
  CASE p_gubun.
    WHEN zca01_s.  "시작
*     COL_POS 값 초기화
      IF pt_fieldcat[] IS INITIAL.
        CLEAR:
          st_col_pos.
      ENDIF.

*     Field catalogue의 FIELDNAME 지정
      pt_fieldcat-fieldname = p_fieldcat_name.

    WHEN zca01_e.  "마지막
*     COL_POS 값 지정
      st_col_pos = st_col_pos + 1.
      pt_fieldcat-col_pos = st_col_pos.

      APPEND pt_fieldcat.
      CLEAR pt_fieldcat.
    WHEN OTHERS.
      CONCATENATE
        'PT_FIELDCAT-'
        p_fieldcat_name
        INTO l_fieldcat_name.

      ASSIGN (l_fieldcat_name) TO <lfs_fieldcat_name>.
*      IF SY-SUBRC EQ 0.
      <lfs_fieldcat_name> = p_fieldcat_value.
*      ENDIF.

  ENDCASE.

ENDFORM.                    " ALV_FC_BUILD_FIELDCATALOG
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_APPEND_LISTHEADER
*&---------------------------------------------------------------------*
FORM alv_fc_append_listheader
  TABLES
    pt_listheader TYPE slis_t_listheader
  USING
    VALUE(p_typ)
    VALUE(p_key)
    VALUE(p_info).
  DATA:
    ls_listheader TYPE slis_listheader.

  ls_listheader-typ = p_typ.           "H(Header),S(Selection),A(Action)
  ls_listheader-key = p_key.
  ls_listheader-info = p_info.

  APPEND ls_listheader TO pt_listheader.
  CLEAR ls_listheader.

ENDFORM.                    " ALV_FC_APPEND_LISTHEADER
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SET_DELTA_CELLS
*&---------------------------------------------------------------------*
FORM alv_cl_set_delta_cells
  TABLES
    pt_delta_cells  STRUCTURE lvc_s_modi
  USING
    VALUE(p_alv_grid) TYPE REF TO cl_gui_alv_grid.

  CALL METHOD p_alv_grid->set_delta_cells
    EXPORTING
      it_delta_cells = pt_delta_cells[].

ENDFORM.                    " ALV_CL_SET_DELTA_CELLS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_APPEND_TOOLBAR_BUTTON
*&---------------------------------------------------------------------*
FORM alv_cl_append_toolbar_button
  TABLES
    pt_toolbar TYPE ttb_button
  USING
    VALUE(p_function) TYPE stb_button-function
    VALUE(p_icon)  "TYPE STB_BUTTON-ICON
    VALUE(p_quickinfo)  "TYPE STB_BUTTON-QUICKINFO
    VALUE(p_butn_type) TYPE stb_button-butn_type
    VALUE(p_disabled) TYPE stb_button-disabled
    VALUE(p_text)  "TYPE STB_BUTTON-TEXT
    VALUE(p_checked) TYPE stb_button-checked.
  DATA:
    ls_toolbar TYPE stb_button.

* BUTN_TYPE
*   0 버튼(일반)
*   1 메뉴 및 기본 버튼
*   2 메뉴
*   3 분리자
*   4 라디오 버튼
*   5 체크박스
*   6 메뉴 옵션

  ls_toolbar-function = p_function.       "Function code
  ls_toolbar-icon = p_icon.               "Icon
  ls_toolbar-quickinfo = p_quickinfo.     "Quick Info.
  ls_toolbar-butn_type = p_butn_type.     "Button type
  ls_toolbar-disabled = p_disabled.       "Activated/Deactivated
  ls_toolbar-text = p_text.               "Button Text
  ls_toolbar-checked = p_checked.         "Selected or not

  APPEND ls_toolbar TO pt_toolbar.
  CLEAR ls_toolbar.

ENDFORM.                    " ALV_CL_APPEND_TOOLBAR_BUTTON
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_DISP_EXEC_MSG1
*&---------------------------------------------------------------------*
FORM alv_fc_disp_exec_msg1
  TABLES
    pt_msg TYPE zcca_t_msg1
  USING
    VALUE(p_grid_title)
    VALUE(p_stru_name)
    VALUE(p_screen_start_column)
    VALUE(p_screen_start_line)
    VALUE(p_screen_end_column).
  DATA:
    ls_layout             TYPE slis_layout_alv,
    ls_variant            TYPE disvariant,
    lt_fieldcat           TYPE slis_t_fieldcat_alv WITH HEADER LINE,
    l_repid               TYPE sy-repid,
    l_tabix               TYPE sy-tabix,
    l_alvbuffer(11)       TYPE c,
    l_screen_start_column TYPE i,
    l_screen_start_line   TYPE i,
    l_screen_end_column   TYPE i,
    l_screen_end_line     TYPE i,
    l_grid_title          TYPE lvc_title,
    l_txt_lines           TYPE char30,
    l_subjt_out           TYPE ZCCACHARX,
    ls_dfies              TYPE dfies.

  l_repid = sy-repid.

* 제목(SUBJT)컬럼 값이 하나라도 있으면
* 제목(SUBJT)컬럼이 나오도록 함
  LOOP AT pt_msg
    TRANSPORTING NO FIELDS
    WHERE subjt IS NOT INITIAL.
    l_subjt_out = zca01_x.
    EXIT.
  ENDLOOP.

*--------------------------------*
* Popup 조회용 화면 크기
*--------------------------------*
  IF p_screen_start_column IS NOT INITIAL OR
     p_screen_start_line IS NOT INITIAL OR
     p_screen_end_column IS NOT INITIAL.
    l_screen_start_column = p_screen_start_column.
    l_screen_start_line   = p_screen_start_line.
    l_screen_end_column   = p_screen_end_column.
*    L_SCREEN_END_LINE     = 30.

    PERFORM set_screen_end_line(zccaa10)
      TABLES
        pt_msg
      CHANGING
        l_screen_end_line.

  ENDIF.

*--------------------------------*
* ALV Grid Variant
*--------------------------------*
  ls_variant-handle  = 'MSG1'.
  ls_variant-report  = l_repid.

*--------------------------------*
* ALV Grid Layout
*--------------------------------*
  ls_layout-zebra               = 'X'.
  ls_layout-colwidth_optimize   = 'X'.
  ls_layout-window_titlebar     = '실행결과 메세지'.
  ls_layout-cell_merge          = 'X'.
  ls_layout-totals_before_items = 'X'.
  ls_layout-box_fieldname       = 'MARK'.
*  LS_LAYOUT-INFO_FIELDNAME      = 'ROWSCOL'.
*  LS_LAYOUT-COLTAB_FIELDNAME    = 'CELLSCOL'.

  l_alvbuffer = 'BFOFF EUOFF'.
  SET PARAMETER ID 'ALVBUFFER' FIELD l_alvbuffer.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_internal_tabname     = p_stru_name
      i_structure_name       = p_stru_name
    CHANGING
      ct_fieldcat            = lt_fieldcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.

  LOOP AT lt_fieldcat.
    l_tabix = sy-tabix.

    lt_fieldcat-key = space.
    lt_fieldcat-fix_column = space.
    lt_fieldcat-no_out = space.

**   고정컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-FIX_COLUMN = 'X'.
*    ENDCASE.

*   컬럼색상
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-EMPHASIZE = 'C500'.
*    ENDCASE.

*   아이콘컬럼설정
    IF lt_fieldcat-fieldname CP 'ICON_*' OR
       lt_fieldcat-fieldname CP '*_ICON'.
      lt_fieldcat-icon = 'X'.
*    ELSE.
*      CASE LT_FIELDCAT-FIELDNAME.
*        WHEN 'FNAME'.
*          LT_FIELDCAT-ICON = 'X'.
*      ENDCASE.
    ENDIF.

*   체크박스컬럼설정
    PERFORM alv_fc_fieldcat_set_checkbox
      CHANGING
         lt_fieldcat.

*   숨기기컬럼설정
    CASE lt_fieldcat-fieldname.
      WHEN 'MSGTY'.
        lt_fieldcat-no_out = 'X'.
      WHEN 'SUBJT'.
*       제목(SUBJT)컬럼 숨기기 설정
        IF l_subjt_out EQ space.
          lt_fieldcat-no_out = 'X'.
        ENDIF.
    ENDCASE.

*   기술적 숨김
    CASE lt_fieldcat-fieldname.
      WHEN 'MARK'.
        lt_fieldcat-tech = 'X'.
    ENDCASE.

*   합계컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-DO_SUM = 'X'.
*    ENDCASE.

*   정렬
    PERFORM alv_fc_fieldcat_just_c
      CHANGING
         lt_fieldcat.

*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-JUST = 'C'.
*    ENDCASE.

*   No Zero
    CASE lt_fieldcat-datatype.
      WHEN 'DEC'
        OR 'INT2'
        OR 'INT4'
        OR 'CURR'
        OR 'QUAN'
        OR 'DATS'
        OR 'TIMS'.
        lt_fieldcat-no_zero = 'X'.
    ENDCASE.

    MODIFY lt_fieldcat INDEX l_tabix.

    CLEAR:
      lt_fieldcat.
  ENDLOOP.

*--------------------------------*
* ALV Grid Title
*--------------------------------*
  CONCATENATE
    p_grid_title
    '   &건'
    INTO l_grid_title SEPARATED BY space.

  WRITE lines( pt_msg ) TO l_txt_lines LEFT-JUSTIFIED.
  REPLACE '&' IN l_grid_title WITH l_txt_lines
    IN CHARACTER MODE.

  CALL FUNCTION 'zcca_ALV_GRID_DISPLAY_SIMPLE'
    EXPORTING
*     I_CALLBACK_PROGRAM_X  = L_REPID
*     I_CALLBACK_PF_STATUS_SET_X = 'ALV_FC_SIMP_PF_STATUS'
*     I_CALLBACK_USER_COMMAND_X  = 'ALV_FC_SIMP_USER_COMM'
      i_structure_name      = p_stru_name
      i_grid_title          = l_grid_title
      is_layout             = ls_layout
      it_fieldcat           = lt_fieldcat[]
*     IT_EXCLUDING          =
*     IT_SORT               =
      is_variant            = ls_variant
*     IS_PRINT              =
      i_screen_start_column = l_screen_start_column
      i_screen_start_line   = l_screen_start_line
      i_screen_end_column   = l_screen_end_column
      i_screen_end_line     = l_screen_end_line
    TABLES
      it_list               = pt_msg.

ENDFORM.                    " ALV_FC_DISP_EXEC_MSG1
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_DISP_EXEC_N_RET_MSG1
*&---------------------------------------------------------------------*
FORM alv_fc_disp_exec_n_ret_msg1
  TABLES
    pt_msg_i TYPE zcca_t_msg1
    pt_msg_o TYPE zcca_t_msg1
  USING
    VALUE(p_gubun)
    VALUE(p_grid_title)
    VALUE(p_stru_name)
    VALUE(p_screen_start_column)
    VALUE(p_screen_start_line)
    VALUE(p_screen_end_column)
  CHANGING
    p_msg_grid_title.
  DATA:
    ls_layout             TYPE slis_layout_alv,
    ls_variant            TYPE disvariant,
    lt_fieldcat           TYPE slis_t_fieldcat_alv WITH HEADER LINE,
    l_repid               TYPE sy-repid,
    l_tabix               TYPE sy-tabix,
    l_alvbuffer(11)       TYPE c,
    l_screen_start_column TYPE i,
    l_screen_start_line   TYPE i,
    l_screen_end_column   TYPE i,
    l_screen_end_line     TYPE i,
    l_grid_title          TYPE lvc_title,
    l_txt_lines           TYPE char30,
    l_subjt_out           TYPE ZCCACHARX.

  CHECK pt_msg_i[] IS NOT INITIAL.

  l_repid = sy-repid.

* 제목(SUBJT)컬럼 값이 하나라도 있으면
* 제목(SUBJT)컬럼이 나오도록 함
  LOOP AT pt_msg_i
    TRANSPORTING NO FIELDS
    WHERE subjt IS NOT INITIAL.
    l_subjt_out = zca01_x.
    EXIT.
  ENDLOOP.

*--------------------------------*
* Popup 조회용 화면 크기
*--------------------------------*
  IF p_screen_start_column IS NOT INITIAL OR
     p_screen_start_line IS NOT INITIAL OR
     p_screen_end_column IS NOT INITIAL.
    l_screen_start_column = p_screen_start_column.
    l_screen_start_line   = p_screen_start_line.
    l_screen_end_column   = p_screen_end_column.
*    L_SCREEN_END_LINE     = 30.

    PERFORM set_screen_end_line(zccaa10)
      TABLES
        pt_msg_i
      CHANGING
        l_screen_end_line.

  ENDIF.

*--------------------------------*
* ALV Grid Variant
*--------------------------------*
  ls_variant-handle  = 'MSG2'.
  ls_variant-report  = l_repid.

*--------------------------------*
* ALV Grid Layout
*--------------------------------*
  ls_layout-zebra               = 'X'.
  ls_layout-colwidth_optimize   = 'X'.
  ls_layout-window_titlebar     = '실행결과 메세지'.
  ls_layout-cell_merge          = 'X'.
  ls_layout-totals_before_items = 'X'.
  ls_layout-box_fieldname       = 'MARK'.
*  LS_LAYOUT-INFO_FIELDNAME      = 'ROWSCOL'.
*  LS_LAYOUT-COLTAB_FIELDNAME    = 'CELLSCOL'.

  l_alvbuffer = 'BFOFF EUOFF'.
  SET PARAMETER ID 'ALVBUFFER' FIELD l_alvbuffer.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_internal_tabname     = p_stru_name
      i_structure_name       = p_stru_name
    CHANGING
      ct_fieldcat            = lt_fieldcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.

  LOOP AT lt_fieldcat.
    l_tabix = sy-tabix.

    lt_fieldcat-key = space.
    lt_fieldcat-fix_column = space.
    lt_fieldcat-no_out = space.

**   고정컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-FIX_COLUMN = 'X'.
*    ENDCASE.

*   컬럼색상
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-EMPHASIZE = 'C500'.
*    ENDCASE.

*   아이콘컬럼설정
    IF lt_fieldcat-fieldname CP 'ICON_*' OR
       lt_fieldcat-fieldname CP '*_ICON'.
      lt_fieldcat-icon = 'X'.
*    ELSE.
*      CASE LT_FIELDCAT-FIELDNAME.
*        WHEN 'FNAME'.
*          LT_FIELDCAT-ICON = 'X'.
*      ENDCASE.
    ENDIF.

*   체크박스컬럼설정
    PERFORM alv_fc_fieldcat_set_checkbox
      CHANGING
         lt_fieldcat.

*   숨기기컬럼설정
    CASE lt_fieldcat-fieldname.
      WHEN 'MSGTY'.
        lt_fieldcat-no_out = 'X'.
      WHEN 'SUBJT'.
*       제목(SUBJT)컬럼 숨기기 설정
        IF l_subjt_out EQ space.
          lt_fieldcat-no_out = 'X'.
        ENDIF.
    ENDCASE.

*   기술적 숨김
    CASE lt_fieldcat-fieldname.
      WHEN 'MARK'.
        lt_fieldcat-tech = 'X'.
    ENDCASE.

*   합계컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-DO_SUM = 'X'.
*    ENDCASE.

*   정렬
    PERFORM alv_fc_fieldcat_just_c
      CHANGING
         lt_fieldcat.

*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-JUST = 'C'.
*    ENDCASE.

*   No Zero
    CASE lt_fieldcat-datatype.
      WHEN 'DEC'
        OR 'INT2'
        OR 'INT4'
        OR 'CURR'
        OR 'QUAN'
        OR 'DATS'
        OR 'TIMS'.
        lt_fieldcat-no_zero = 'X'.
    ENDCASE.

    MODIFY lt_fieldcat INDEX l_tabix.

    CLEAR:
      lt_fieldcat.
  ENDLOOP.

*--------------------------------*
* ALV Grid Title
*--------------------------------*
  CASE p_gubun.

    WHEN zca01_e.  "점검 오류 메세지
      CONCATENATE
        p_grid_title
        '점검 오류 메세지   &건'
        INTO l_grid_title SEPARATED BY space.

    WHEN zca01_r.  "실행결과 메세지
      CONCATENATE
        p_grid_title
        '실행 결과 메세지   &건'
        INTO l_grid_title SEPARATED BY space.

    WHEN OTHERS.
      CONCATENATE
        p_grid_title
        '   &건'
        INTO l_grid_title SEPARATED BY space.

  ENDCASE.

  WRITE lines( pt_msg_i ) TO l_txt_lines LEFT-JUSTIFIED.
  REPLACE '&' IN l_grid_title WITH l_txt_lines
    IN CHARACTER MODE.

  CALL FUNCTION 'zcca_ALV_GRID_DISPLAY_SIMPLE'
    EXPORTING
*     I_CALLBACK_PROGRAM_X  = L_REPID
*     I_CALLBACK_PF_STATUS_SET_X = 'ALV_FC_SIMP_PF_STATUS'
*     I_CALLBACK_USER_COMMAND_X  = 'ALV_FC_SIMP_USER_COMM'
      i_structure_name      = p_stru_name
      i_grid_title          = l_grid_title
      is_layout             = ls_layout
      it_fieldcat           = lt_fieldcat[]
*     IT_EXCLUDING          =
*     IT_SORT               =
      is_variant            = ls_variant
*     IS_PRINT              =
      i_screen_start_column = l_screen_start_column
      i_screen_start_line   = l_screen_start_line
      i_screen_end_column   = l_screen_end_column
      i_screen_end_line     = l_screen_end_line
    TABLES
      it_list               = pt_msg_i.

  APPEND LINES OF pt_msg_i TO pt_msg_o.
  CLEAR pt_msg_i[].
  p_msg_grid_title = p_grid_title.

ENDFORM.                    " ALV_FC_DISP_EXEC_N_RET_MSG1
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_RESET_FIELDCAT_COL_POS
*&---------------------------------------------------------------------*
FORM alv_cl_reset_fieldcat_col_pos
  USING
    VALUE(pt_dfies) TYPE zcca_t_dfies
  CHANGING
    pt_fcat TYPE lvc_t_fcat.
  DATA:
    l_col_pos TYPE lvc_s_fcat-col_pos,
    ls_dfies  TYPE zcca_s_dfies,
    lt_fcat   TYPE lvc_t_fcat WITH HEADER LINE.
  DATA: BEGIN OF lt_fcat_text OCCURS 0,
          code_fieldname TYPE lvc_s_fcat-fieldname,
          s_fcat         TYPE lvc_s_fcat,
        END OF lt_fcat_text.

  lt_fcat[] = pt_fcat[].

  CLEAR pt_fcat[].

* 내역필드 확인
  PERFORM append_text_fieldcat(zccaa10)
    TABLES
      lt_fcat
      lt_fcat_text
      pt_dfies.

  SORT lt_fcat_text BY
    code_fieldname.

  LOOP AT lt_fcat.

    lt_fcat-col_pos =
      l_col_pos =
        l_col_pos + 1.

    APPEND lt_fcat TO pt_fcat.

*   Primary key field 중 내역필드 확인
    READ TABLE lt_fcat_text
      WITH KEY
        code_fieldname = lt_fcat-fieldname
      BINARY SEARCH.
    IF sy-subrc EQ 0.

      lt_fcat_text-s_fcat-col_pos =
        l_col_pos =
          l_col_pos + 1.

      APPEND lt_fcat_text-s_fcat TO pt_fcat.

      CLEAR lt_fcat_text.
    ENDIF.

    CLEAR:
      lt_fcat.
  ENDLOOP.

ENDFORM.                    " ALV_CL_RESET_FIELDCAT_COL_POS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_COPY_ROWS_PROCESS
*&---------------------------------------------------------------------*
FORM alv_cl_copy_rows_process
  TABLES
    pt_list
    pt_idx_rows TYPE lvc_t_row
    pt_rows TYPE lvc_t_row
  USING
    VALUE(ps_erae_fname) TYPE zccas0010
    VALUE(p_chk_program) TYPE program
    VALUE(p_chk_subroutine) TYPE subroutine.
  DATA:
    ls_rows    TYPE lvc_s_row,
    lrf_s_list TYPE REF TO data,
    l_index    TYPE lvc_index,
    l_cnt_ins  TYPE i.
  FIELD-SYMBOLS:
    <lfs_s_list> TYPE any,
    <lfs_recty>  TYPE zcerecty,
    <lfs_erdat>  TYPE sy-datum,
    <lfs_erzet>  TYPE sy-uzeit,
    <lfs_ernam>  TYPE sy-uname,
    <lfs_aedat>  TYPE sy-datum,
    <lfs_aezet>  TYPE sy-uzeit,
    <lfs_aenam>  TYPE sy-uname.

* 행복사
* 기존 데이터의 레코드유형(RECTY)인 E(기존)를 가지고
* 필드값 유효성 체크에서 리스트내 중복 확인을 함

  CREATE DATA lrf_s_list LIKE LINE OF pt_list.
  ASSIGN lrf_s_list->* TO <lfs_s_list>.

  ASSIGN COMPONENT:
    'RECTY'             OF STRUCTURE <lfs_s_list> TO <lfs_recty>,
    ps_erae_fname-erdat OF STRUCTURE <lfs_s_list> TO <lfs_erdat>,
    ps_erae_fname-erzet OF STRUCTURE <lfs_s_list> TO <lfs_erzet>,
    ps_erae_fname-ernam OF STRUCTURE <lfs_s_list> TO <lfs_ernam>,
    ps_erae_fname-aedat OF STRUCTURE <lfs_s_list> TO <lfs_aedat>,
    ps_erae_fname-aezet OF STRUCTURE <lfs_s_list> TO <lfs_aezet>,
    ps_erae_fname-aenam OF STRUCTURE <lfs_s_list> TO <lfs_aenam>.

* 선택한 행 아래로 복사
  LOOP AT pt_rows.

*   삽입한 건수 만큼 Index번호 증가 시킴
    l_index = pt_rows-index + l_cnt_ins.

    READ TABLE pt_list INTO <lfs_s_list>
      INDEX l_index.

    IF <lfs_erdat> IS ASSIGNED.
      CLEAR <lfs_erdat>.
    ENDIF.

    IF <lfs_erzet> IS ASSIGNED.
      CLEAR <lfs_erzet>.
    ENDIF.

    IF <lfs_ernam> IS ASSIGNED.
      CLEAR <lfs_ernam>.
    ENDIF.

    IF <lfs_aedat> IS ASSIGNED.
      CLEAR <lfs_aedat>.
    ENDIF.

    IF <lfs_aezet> IS ASSIGNED.
      CLEAR <lfs_aezet>.
    ENDIF.

    IF <lfs_aenam> IS ASSIGNED.
      CLEAR <lfs_aenam>.
    ENDIF.

**   ALV refresh 후 행선택 유지
*    LS_ROWS-INDEX = L_TABIX.
*
*    APPEND LS_ROWS TO PT_IDX_ROWS.
*    CLEAR LS_ROWS.
*
**   삽입할 Index번호 : 현재 Index번호 아래 삽입
*    L_TABIX = L_TABIX + '1'.

    <lfs_recty> = zca01_recty_n.  "신규

*   필드값 유효성 체크
    PERFORM (p_chk_subroutine) IN PROGRAM (p_chk_program) IF FOUND
      USING
        0  "L_INDEX
      CHANGING
        <lfs_s_list>.

*   선택행 다음행에 삽입
    PERFORM alv_cl_insert_new_data_to_list
      TABLES
        pt_list
        pt_idx_rows
      USING
        l_index
        <lfs_s_list>
      CHANGING
        l_cnt_ins.

    CLEAR:
      <lfs_s_list>,
      l_index,
      pt_rows.
  ENDLOOP.

ENDFORM.                    " ALV_CL_COPY_ROWS_PROCESS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_INSERT_ROWS_PROCESS
*&---------------------------------------------------------------------*
FORM alv_cl_insert_rows_process
  TABLES
    pt_list
    pt_idx_rows TYPE lvc_t_row
    pt_rows TYPE lvc_t_row
  USING
    VALUE(p_chk_program) TYPE program
    VALUE(p_chk_subroutine) TYPE subroutine
    VALUE(ps_list).
  DATA:
    ls_rows    TYPE lvc_s_row,
    lrf_s_list TYPE REF TO data,
    l_index    TYPE lvc_index,
    l_cnt_ins  TYPE i.
  FIELD-SYMBOLS:
    <lfs_s_list> TYPE any,
    <lfs_recty>  TYPE zcerecty.

* 행삽입
* 빈 행값을 가지고 필드값 유효성 체크를 하여 나온 행 값을
* 선택한 행 수 만큼 행 아래 행에 추가함

  CREATE DATA lrf_s_list LIKE LINE OF pt_list.
  ASSIGN lrf_s_list->* TO <lfs_s_list>.

  ASSIGN COMPONENT:
    'RECTY' OF STRUCTURE <lfs_s_list> TO <lfs_recty>.

* 선택한 행에 빈행 삽입
  LOOP AT pt_rows.

*   삽입한 건수 만큼 Index번호 증가 시킴
    l_index = pt_rows-index + l_cnt_ins.

*   기본값 이동
    MOVE-CORRESPONDING ps_list TO <lfs_s_list>.

    <lfs_recty> = zca01_recty_n.  "신규

*   필드값 유효성 체크
    PERFORM (p_chk_subroutine) IN PROGRAM (p_chk_program) IF FOUND
      USING
        l_index
      CHANGING
        <lfs_s_list>.

*   선택행 다음행에 삽입
    PERFORM alv_cl_insert_new_data_to_list
      TABLES
        pt_list
        pt_idx_rows
      USING
        l_index
        <lfs_s_list>
      CHANGING
        l_cnt_ins.

    CLEAR:
      <lfs_s_list>,
      l_index,
      pt_rows.
  ENDLOOP.

ENDFORM.                    " ALV_CL_INSERT_ROWS_PROCESS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_APPEND_ROWS_PROCESS
*&---------------------------------------------------------------------*
FORM alv_cl_append_rows_process
  TABLES
    pt_list
  USING
    VALUE(p_chk_program) TYPE program
    VALUE(p_chk_subroutine) TYPE subroutine
    VALUE(ps_list).
  DATA:
    l_lines    TYPE i,
    lrf_s_list TYPE REF TO data.
  FIELD-SYMBOLS:
    <lfs_s_list> TYPE any,
    <lfs_recty>  TYPE zcerecty.

  CREATE DATA lrf_s_list LIKE LINE OF pt_list.
  ASSIGN lrf_s_list->* TO <lfs_s_list>.

* 현재 리스트의 건수
  l_lines = lines( pt_list ).

  ASSIGN COMPONENT:
    'RECTY' OF STRUCTURE <lfs_s_list> TO <lfs_recty>.

* 리스트 마지막 행 아래에 빈행 추가
  DO 20 TIMES.

    l_lines = l_lines + 1.

*   기본값 이동
    MOVE-CORRESPONDING ps_list TO <lfs_s_list>.

    <lfs_recty> = zca01_recty_n.  "신규

*   필드값 유효성 체크
    PERFORM (p_chk_subroutine) IN PROGRAM (p_chk_program) IF FOUND
      USING
        l_lines
      CHANGING
        <lfs_s_list>.

    APPEND <lfs_s_list> TO pt_list.
    CLEAR <lfs_s_list>.

  ENDDO.

ENDFORM.                    " ALV_CL_APPEND_ROWS_PROCESS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_DELETE_ROWS_PROCESS
*&---------------------------------------------------------------------*
FORM alv_cl_delete_rows_process
  TABLES
    pt_list
    pt_list_dl
    pt_rows TYPE lvc_t_row.
  DATA:
    l_tabix       TYPE sy-tabix,
    l_cnt         TYPE i,
    lrf_s_list_dl TYPE REF TO data.
  FIELD-SYMBOLS:
    <lfs_s_list>    TYPE any,
    <lfs_s_list_dl> TYPE any,
    <lfs_recty>     TYPE zcerecty,
    <lfs_statu>     TYPE zcestatu.

  CREATE DATA lrf_s_list_dl LIKE LINE OF pt_list_dl.
  ASSIGN lrf_s_list_dl->* TO <lfs_s_list_dl>.

  LOOP AT pt_rows.

*   삭제된 건수 만큼 Index번호를 감소 시킴
    l_tabix = pt_rows-index - l_cnt.

*   삭제할 행 읽어서 삭제용 인터널테이블으로 옮긴 후
*   기존행 삭제
    READ TABLE pt_list ASSIGNING <lfs_s_list>
      INDEX l_tabix.

    ASSIGN COMPONENT:
      'RECTY' OF STRUCTURE <lfs_s_list> TO <lfs_recty>,
      'STATU' OF STRUCTURE <lfs_s_list> TO <lfs_statu>.

*   기존데이터이거나 신규데이터 중 오류가 없는 건만
*   복원용 삭제리스트에 추가
    IF <lfs_recty> EQ zca01_recty_e OR        "기존
       ( <lfs_recty> EQ zca01_recty_n AND     "신규
         <lfs_statu> NE zca01_statu_e ).      "오류
      MOVE-CORRESPONDING <lfs_s_list> TO <lfs_s_list_dl>.

      APPEND <lfs_s_list_dl> TO pt_list_dl.
      CLEAR <lfs_s_list_dl>.

    ENDIF.

*   선택한 행 삭제
    DELETE pt_list INDEX l_tabix.

*   삭제한 건수
    l_cnt = l_cnt + 1.

    UNASSIGN:
      <lfs_recty>,
      <lfs_statu>.
    CLEAR:
      pt_rows.
  ENDLOOP.

ENDFORM.                    " ALV_CL_DELETE_ROWS_PROCESS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_INSERT_NEW_DATA_TO_LIST
*&---------------------------------------------------------------------*
FORM alv_cl_insert_new_data_to_list
  TABLES
    pt_list
    pt_idx_rows TYPE lvc_t_row
  USING
    VALUE(p_index) TYPE lvc_index
    VALUE(ps_list)
  CHANGING
    p_cnt_ins TYPE i.
  DATA:
    l_tabix TYPE sy-tabix.

* 삽입할 Index번호 : 현재 Index번호 아래 삽입
  p_index = p_index + '1'.

  INSERT ps_list INTO pt_list
    INDEX p_index.

* 삽입한 건수
  p_cnt_ins = p_cnt_ins + 1.

* 처리되지 않고 남은 선택행의 번호를 증번함
  LOOP AT pt_idx_rows
    WHERE index GE p_index.
    l_tabix = sy-tabix.

    pt_idx_rows-index = pt_idx_rows-index + '1'.

    MODIFY pt_idx_rows INDEX l_tabix
      TRANSPORTING
        index.

    CLEAR:
      pt_idx_rows.
  ENDLOOP.

ENDFORM.                    " ALV_CL_INSERT_NEW_DATA_TO_LIST
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_MOVE_ROWS_PROCESS
*&---------------------------------------------------------------------*
FORM alv_cl_move_rows_process
  TABLES
    pt_list
    pt_idx_rows TYPE lvc_t_row
    pt_rows TYPE lvc_t_row
  USING
    VALUE(p_ucomm) TYPE sy-ucomm.
  DATA:
    l_tabix    TYPE lvc_index,
    l_lines    TYPE lvc_index,
    lrf_s_list TYPE REF TO data.
  FIELD-SYMBOLS:
    <lfs_s_list>   TYPE any.

* 행이동
  CREATE DATA lrf_s_list LIKE LINE OF pt_list.
  ASSIGN lrf_s_list->* TO <lfs_s_list>.

  CLEAR:
    pt_idx_rows[].

  CASE p_ucomm.

    WHEN 'MOVE_TO_FIRS'   "첫행으로 이동
      OR 'MOVE_TO_PREV'.  "이전행으로 이동
      LOOP AT pt_rows.

        IF pt_rows-index EQ '1'.
          l_tabix = '1'.

        ELSE.
*         삽입할 행 계산
          CASE p_ucomm.
            WHEN 'MOVE_TO_FIRS'.  "첫행으로 이동
              l_tabix = l_tabix + '1'.
            WHEN 'MOVE_TO_PREV'.  "이전행으로 이동
              l_tabix = pt_rows-index - '1'.
          ENDCASE.

*         삽입할 행번호가 이미 있는 지 확인하여
*         있으면 그대로 두고
*         없으면 선택한 행을 삭제하고 그 행으로 삽입
          READ TABLE pt_idx_rows
            WITH KEY
              index = l_tabix
            BINARY SEARCH
            TRANSPORTING NO FIELDS.
          IF sy-subrc EQ 0.
*           선택한 행을 삽한 한 것으로 간주
            l_tabix = pt_rows-index.
          ELSE.
*           선택한 행 값 받아둠
            READ TABLE pt_list INTO <lfs_s_list>
              INDEX pt_rows-index.
*           선택한 행 삭제
            DELETE pt_list INDEX pt_rows-index.
*           받아 둔 선택한 행 값 삽입할 행에 삽입
            INSERT <lfs_s_list> INTO pt_list INDEX l_tabix.
            CLEAR <lfs_s_list>.

          ENDIF.

        ENDIF.

*       ALV refresh 후 행선택 유지
        pt_idx_rows-index = l_tabix.

        APPEND pt_idx_rows.
        CLEAR pt_idx_rows.

        CLEAR:
          pt_rows.
      ENDLOOP.

    WHEN 'MOVE_TO_NEXT'   "다음행으로 이동
      OR 'MOVE_TO_LAST'.  "끝행 이동
      SORT pt_rows BY
        index DESCENDING.

      l_lines = lines( pt_list ).
      l_tabix = l_lines + '1'.

      LOOP AT pt_rows.

        IF pt_rows-index EQ l_lines.
          l_tabix = l_lines.

        ELSE.
*         삽입할 행 계산
          CASE p_ucomm.
            WHEN 'MOVE_TO_NEXT'.  "다음행으로 이동
              l_tabix = pt_rows-index + '1'.
            WHEN 'MOVE_TO_LAST'.  "끝행 이동
              l_tabix = l_tabix - '1'.
          ENDCASE.

*         삽입할 행번호가 이미 있는 지 확인하여
*         있으면 그대로 두고
*         없으면 선택한 행을 삭제하고 그 행으로 삽입
          READ TABLE pt_idx_rows
            WITH KEY
              index = l_tabix
            BINARY SEARCH
            TRANSPORTING NO FIELDS.
          IF sy-subrc EQ 0.
*           선택한 행을 삽한 한 것으로 간주
            l_tabix = pt_rows-index.
          ELSE.
*           선택한 행 값 받아둠
            READ TABLE pt_list INTO <lfs_s_list>
              INDEX pt_rows-index.
*           선택한 행 삭제
            DELETE pt_list INDEX pt_rows-index.
*           받아 둔 선택한 행 값 삽입할 행에 삽입
            INSERT <lfs_s_list> INTO pt_list INDEX l_tabix.
            CLEAR <lfs_s_list>.

          ENDIF.

        ENDIF.

*       ALV refresh 후 행선택 유지
        pt_idx_rows-index = l_tabix.

        APPEND pt_idx_rows.
        CLEAR pt_idx_rows.

        SORT pt_idx_rows BY
          index.

        CLEAR:
          pt_rows.
      ENDLOOP.

  ENDCASE.

ENDFORM.                    " ALV_CL_MOVE_ROWS_PROCESS
*&---------------------------------------------------------------------*
*&      Form  ALV_CL_SORT_COLUMNS_PROCESS
*&---------------------------------------------------------------------*
FORM alv_cl_sort_columns_process
  TABLES
    pt_list
    pt_cols TYPE lvc_t_col
  USING
    VALUE(p_ucomm) TYPE sy-ucomm.
  DATA:
    lt_sortorder TYPE abap_sortorder_tab.

  LOOP AT pt_cols.

    CASE p_ucomm.

      WHEN 'SORT_ASC'.  "오름차순 정렬
        PERFORM append_field_to_sortorder_tab(zccaa10)
          USING
            pt_cols-fieldname             "Fieldname
            space                          "Sort Direction
            space                          "Sorting AS TEXT or Not
          CHANGING
            lt_sortorder.

      WHEN 'SORT_DSC'.  "내림차순 정렬
        PERFORM append_field_to_sortorder_tab(zccaa10)
          USING
            pt_cols-fieldname             "Fieldname
            zca01_x                        "Sort Direction
            space                          "Sorting AS TEXT or Not
          CHANGING
            lt_sortorder.

    ENDCASE.

    CLEAR:
      pt_cols.
  ENDLOOP.

* 정렬
  SORT pt_list BY
    (lt_sortorder).

ENDFORM.                    " ALV_CL_SORT_COLUMNS_PROCESS
*---------------------------------------------------------------------*
*&      Form  ALV_CELLSCOL_FOR_RETMG
*---------------------------------------------------------------------*
FORM alv_cellscol_for_retmg
  USING
    VALUE(p_retcd) TYPE zceretcd
  CHANGING
    pt_cellscol TYPE lvc_t_scol.
  DATA:
    ls_cellscol TYPE lvc_s_scol.


  CASE p_retcd.

    WHEN zca01_retcd_s.  "성공
      ls_cellscol-fname = 'RETMG'.
      ls_cellscol-color-col = 5.
      ls_cellscol-color-int = 0.
      ls_cellscol-color-inv = 1.
      ls_cellscol-nokeycol  = ' '.

      INSERT ls_cellscol INTO TABLE pt_cellscol.

    WHEN zca01_retcd_e.  "오류
      ls_cellscol-fname = 'RETMG'.
      ls_cellscol-color-col = 6.
      ls_cellscol-color-int = 0.
      ls_cellscol-color-inv = 1.
      ls_cellscol-nokeycol  = ' '.

      INSERT ls_cellscol INTO TABLE pt_cellscol.

  ENDCASE.

ENDFORM.                    " ALV_CELLSCOL_FOR_RETMG
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_DISPLAY_BAPIRET_LIST
*&---------------------------------------------------------------------*
FORM alv_fc_display_bapiret_list
  TABLES
    pt_bapiret "TYPE BAPIRET2_T
  USING
    VALUE(p_struname)
    VALUE(p_grid_title).
  DATA:
    ls_layout             TYPE slis_layout_alv,
    ls_variant            TYPE disvariant,
    lt_fieldcat           TYPE slis_t_fieldcat_alv WITH HEADER LINE,
    l_repid               TYPE sy-repid,
    l_tabix               TYPE sy-tabix,
    l_alvbuffer(11)       TYPE c,
    l_screen_start_column TYPE i,
    l_screen_start_line   TYPE i,
    l_screen_end_column   TYPE i,
    l_screen_end_line     TYPE i,
    l_grid_title          TYPE lvc_title,
    l_txt_lines           TYPE char30,
    l_subjt_out           TYPE ZCCACHARX,
    ls_dfies              TYPE dfies,
    lrf_t_bapiret         TYPE REF TO data,
    lrf_s_bapiret         TYPE REF TO data.
*  CONSTANTS:
*    C_STRUNAME TYPE STRUNAME VALUE 'zcca_S_BAPIRET2'.
  FIELD-SYMBOLS:
    <lfs_s_bapiret_fr>,
    <lfs_t_bapiret>    TYPE STANDARD TABLE,
    <lfs_s_bapiret_to>,
    <lfs_type>         TYPE bapi_mtype,
    <lfs_type_icon>    TYPE ZCESTATU_ICON..
*  L_REPID = SY-REPID.

* ALV용 Internal table
  CREATE DATA lrf_t_bapiret TYPE TABLE OF (p_struname).
  ASSIGN lrf_t_bapiret->* TO <lfs_t_bapiret>.

  CHECK <lfs_t_bapiret> IS ASSIGNED.

* <LFS_T_BAPIRET>의 Header line
  CREATE DATA lrf_s_bapiret TYPE (p_struname).
  ASSIGN lrf_s_bapiret->* TO <lfs_s_bapiret_to>.

* 리턴메세지 데이터를 리스트 조회용 데이터로 이동
  LOOP AT pt_bapiret
    ASSIGNING <lfs_s_bapiret_fr>.

    MOVE-CORRESPONDING <lfs_s_bapiret_fr> TO <lfs_s_bapiret_to>.

    ASSIGN COMPONENT:
      'TYPE'      OF STRUCTURE <lfs_s_bapiret_to> TO <lfs_type>,
      'TYPE_ICON' OF STRUCTURE <lfs_s_bapiret_to> TO <lfs_type_icon>.

    IF <lfs_type> IS ASSIGNED AND
       <lfs_type_icon> IS ASSIGNED.
*     메세지유형 아이콘
      PERFORM icon_create_for_msgty(zccaa10)
        USING
          <lfs_type>
        CHANGING
          <lfs_type_icon>.
    ENDIF.

    APPEND <lfs_s_bapiret_to> TO <lfs_t_bapiret>.
    CLEAR <lfs_s_bapiret_to>.

  ENDLOOP.

*--------------------------------*
* Popup 조회용 화면 크기
*--------------------------------*
  l_screen_start_column = 30.
  l_screen_start_line   = 3.
  l_screen_end_column   = 200.
*  L_SCREEN_END_LINE     = 30.

  PERFORM set_screen_end_line(zccaa10)
    TABLES
      <lfs_t_bapiret>
    CHANGING
      l_screen_end_line.

*--------------------------------*
* ALV Grid Variant
*--------------------------------*
  ls_variant-handle  = 'BRL1'.
  ls_variant-report  = l_repid.

*--------------------------------*
* ALV Grid Layout
*--------------------------------*
  ls_layout-zebra               = 'X'.
  ls_layout-colwidth_optimize   = 'X'.
  ls_layout-window_titlebar     = 'BAPI 리턴 메세지 리스트'.
  ls_layout-cell_merge          = 'X'.
  ls_layout-totals_before_items = 'X'.
  ls_layout-box_fieldname       = 'MARK'.
*  LS_LAYOUT-INFO_FIELDNAME      = 'ROWSCOL'.
*  LS_LAYOUT-COLTAB_FIELDNAME    = 'CELLSCOL'.

  l_alvbuffer = 'BFOFF EUOFF'.
  SET PARAMETER ID 'ALVBUFFER' FIELD l_alvbuffer.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_internal_tabname     = p_struname
      i_structure_name       = p_struname
    CHANGING
      ct_fieldcat            = lt_fieldcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.

  LOOP AT lt_fieldcat.
    l_tabix = sy-tabix.

    lt_fieldcat-key = space.
    lt_fieldcat-fix_column = space.
    lt_fieldcat-no_out = space.

**   고정컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-FIX_COLUMN = 'X'.
*    ENDCASE.

*   컬럼색상
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-EMPHASIZE = 'C500'.
*    ENDCASE.

*   아이콘컬럼설정
    IF lt_fieldcat-fieldname CP 'ICON_*' OR
       lt_fieldcat-fieldname CP '*_ICON'.
      lt_fieldcat-icon = 'X'.
*    ELSE.
*      CASE LT_FIELDCAT-FIELDNAME.
*        WHEN 'FNAME'.
*          LT_FIELDCAT-ICON = 'X'.
*      ENDCASE.
    ENDIF.

*   체크박스컬럼설정
    PERFORM alv_fc_fieldcat_set_checkbox
      CHANGING
         lt_fieldcat.

*   숨기기컬럼설정
    CASE lt_fieldcat-fieldname.
      WHEN 'TYPE'.
        lt_fieldcat-no_out = 'X'.
    ENDCASE.

*   기술적 숨김
    CASE lt_fieldcat-fieldname.
      WHEN 'MARK'.
        lt_fieldcat-tech = 'X'.
    ENDCASE.

*   합계컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-DO_SUM = 'X'.
*    ENDCASE.

*   정렬
    CASE lt_fieldcat-fieldname.
      WHEN 'TYPE'
        OR 'ID'
        OR 'CODE'
        OR 'NUMBER'
        OR 'LOG_MSG_NO'.
        lt_fieldcat-just = 'C'.
      WHEN OTHERS.
        PERFORM alv_fc_fieldcat_just_c
          CHANGING
             lt_fieldcat.
    ENDCASE.

*   No Zero
    CASE lt_fieldcat-datatype.
      WHEN 'DEC'
        OR 'INT2'
        OR 'INT4'
        OR 'CURR'
        OR 'QUAN'
        OR 'DATS'
        OR 'TIMS'.
        lt_fieldcat-no_zero = 'X'.
    ENDCASE.

*   컬럼명설정
    CASE lt_fieldcat-fieldname.
      WHEN 'TYPE_ICON'.          "메세지 유형 아이콘
        lt_fieldcat-seltext_s = '유형'.
        lt_fieldcat-reptext_ddic =
        lt_fieldcat-seltext_m = '메세지 유형'.
        lt_fieldcat-seltext_l = '메세지 유형 아이콘'.
    ENDCASE.

    MODIFY lt_fieldcat INDEX l_tabix.

    CLEAR:
      lt_fieldcat.
  ENDLOOP.

*--------------------------------*
* ALV Grid Title
*--------------------------------*
  CONCATENATE
    p_grid_title
    '   &건'
    INTO l_grid_title SEPARATED BY space.

  WRITE lines( <lfs_t_bapiret> ) TO l_txt_lines LEFT-JUSTIFIED.
  REPLACE '&' IN l_grid_title WITH l_txt_lines
    IN CHARACTER MODE.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
*     I_BACKGROUND_ID       = 'ALV_BACKGROUND' " BACK GROUND 무늬
*     I_BUFFER_ACTIVE       = ' '
*     I_CALLBACK_PROGRAM    = L_REPID
*     I_CALLBACK_PF_STATUS_SET = L_CALLBACK_PF_STATUS_SET
*     I_CALLBACK_USER_COMMAND  = L_CALLBACK_USER_COMMAND
*     I_CALLBACK_TOP_OF_PAGE   = C_ALV_TOP_OF_PAGE
      i_structure_name      = p_struname
      i_grid_title          = l_grid_title
      is_layout             = ls_layout
      it_fieldcat           = lt_fieldcat[]
*     IT_EXCLUDING          = LT_EXCLUDING[]
*     IT_SORT               = IT_SORT
*     I_DEFAULT             = 'X'
      i_save                = 'A'
      is_variant            = ls_variant
*     IT_EVENTS             = IT_EVENTS
*     IT_EVENT_EXIT         = IT_EVENT_EXIT
*     IS_PRINT              = LS_PRINT
      i_screen_start_column = l_screen_start_column
      i_screen_start_line   = l_screen_start_line
      i_screen_end_column   = l_screen_end_column
      i_screen_end_line     = l_screen_end_line
    TABLES
      t_outtab              = <lfs_t_bapiret>.

ENDFORM.                    " ALV_FC_DISPLAY_BAPIRET_LIST
*&---------------------------------------------------------------------*
*&      Form  ALV_FC_DISPLAY_BDCMSG_LIST
*&---------------------------------------------------------------------*
FORM alv_fc_display_bdcmsg_list
  TABLES
    pt_bdcmsg TYPE tab_bdcmsgcoll
  USING
    VALUE(p_grid_title).
  DATA:
    ls_layout             TYPE slis_layout_alv,
    ls_variant            TYPE disvariant,
    lt_fieldcat           TYPE slis_t_fieldcat_alv WITH HEADER LINE,
    l_repid               TYPE sy-repid,
    l_tabix               TYPE sy-tabix,
    l_alvbuffer(11)       TYPE c,
    l_screen_start_column TYPE i,
    l_screen_start_line   TYPE i,
    l_screen_end_column   TYPE i,
    l_screen_end_line     TYPE i,
    l_grid_title          TYPE lvc_title,
    l_txt_lines           TYPE char30,
    l_subjt_out           TYPE ZCCACHARX,
    ls_dfies              TYPE dfies,
    lt_bdcmsg             TYPE zcca_t_bdcmsg WITH HEADER LINE.
  CONSTANTS:
    c_struname TYPE struname VALUE 'ZCCA_S_BDCMSG'.
*  L_REPID = SY-REPID.

* 리턴메세지 데이터를 리스트 조회용 데이터로 이동
  LOOP AT pt_bdcmsg.

    MOVE-CORRESPONDING pt_bdcmsg TO lt_bdcmsg.

*   메세지유형 아이콘
    PERFORM icon_create_for_msgty(zccaa10)
      USING
        lt_bdcmsg-msgtyp
      CHANGING
        lt_bdcmsg-msgtyp_icon.

*   메세지
    PERFORM message_text_build(zccaa10)
      USING
        lt_bdcmsg-msgid
        lt_bdcmsg-msgnr
        lt_bdcmsg-msgv1
        lt_bdcmsg-msgv2
        lt_bdcmsg-msgv3
        lt_bdcmsg-msgv4
      CHANGING
        lt_bdcmsg-message.

    APPEND lt_bdcmsg.
    CLEAR lt_bdcmsg.

    CLEAR:
      pt_bdcmsg.
  ENDLOOP.

*--------------------------------*
* Popup 조회용 화면 크기
*--------------------------------*
  l_screen_start_column = 30.
  l_screen_start_line   = 3.
  l_screen_end_column   = 200.
*  L_SCREEN_END_LINE     = 30.

  PERFORM set_screen_end_line(zccaa10)
    TABLES
      lt_bdcmsg
    CHANGING
      l_screen_end_line.

*--------------------------------*
* ALV Grid Variant
*--------------------------------*
  ls_variant-handle  = 'BML1'.
  ls_variant-report  = l_repid.

*--------------------------------*
* ALV Grid Layout
*--------------------------------*
  ls_layout-zebra               = 'X'.
  ls_layout-colwidth_optimize   = 'X'.
  ls_layout-window_titlebar     = 'BDC 결과 메세지 리스트'.
  ls_layout-cell_merge          = 'X'.
  ls_layout-totals_before_items = 'X'.
  ls_layout-box_fieldname       = 'MARK'.
*  LS_LAYOUT-INFO_FIELDNAME      = 'ROWSCOL'.
*  LS_LAYOUT-COLTAB_FIELDNAME    = 'CELLSCOL'.

  l_alvbuffer = 'BFOFF EUOFF'.
  SET PARAMETER ID 'ALVBUFFER' FIELD l_alvbuffer.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_internal_tabname     = c_struname
      i_structure_name       = c_struname
    CHANGING
      ct_fieldcat            = lt_fieldcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.

  LOOP AT lt_fieldcat.
    l_tabix = sy-tabix.

    lt_fieldcat-key = space.
    lt_fieldcat-fix_column = space.
    lt_fieldcat-no_out = space.

**   고정컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-FIX_COLUMN = 'X'.
*    ENDCASE.

*   컬럼색상
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-EMPHASIZE = 'C500'.
*    ENDCASE.

*   아이콘컬럼설정
    IF lt_fieldcat-fieldname CP 'ICON_*' OR
       lt_fieldcat-fieldname CP '*_ICON'.
      lt_fieldcat-icon = 'X'.
*    ELSE.
*      CASE LT_FIELDCAT-FIELDNAME.
*        WHEN 'FNAME'.
*          LT_FIELDCAT-ICON = 'X'.
*      ENDCASE.
    ENDIF.

*   체크박스컬럼설정
    PERFORM alv_fc_fieldcat_set_checkbox
      CHANGING
         lt_fieldcat.

*   숨기기컬럼설정
    CASE lt_fieldcat-fieldname.
      WHEN 'MSGTYP'
        OR 'MSGSPRA'.
        lt_fieldcat-no_out = 'X'.
    ENDCASE.

*   기술적 숨김
    CASE lt_fieldcat-fieldname.
      WHEN 'MARK'.
        lt_fieldcat-tech = 'X'.
    ENDCASE.

*   합계컬럼설정
*    CASE LT_FIELDCAT-FIELDNAME.
*      WHEN 'FNAME'.
*        LT_FIELDCAT-DO_SUM = 'X'.
*    ENDCASE.

*   정렬
    CASE lt_fieldcat-fieldname.
      WHEN 'DYNUMB'
        OR 'MSGTYP'
        OR 'MSGSPRA'
        OR 'MSGID'
        OR 'MSGNR'.
        lt_fieldcat-just = 'C'.
      WHEN OTHERS.
        PERFORM alv_fc_fieldcat_just_c
          CHANGING
             lt_fieldcat.
    ENDCASE.

*   No Zero
    CASE lt_fieldcat-datatype.
      WHEN 'DEC'
        OR 'INT2'
        OR 'INT4'
        OR 'CURR'
        OR 'QUAN'
        OR 'DATS'
        OR 'TIMS'.
        lt_fieldcat-no_zero = 'X'.
    ENDCASE.

*   컬럼명설정
    CASE lt_fieldcat-fieldname.
      WHEN 'MSGTYP_ICON'.          "메세지 유형 아이콘
        lt_fieldcat-seltext_s = '유형'.
        lt_fieldcat-reptext_ddic =
        lt_fieldcat-seltext_m = '메세지 유형'.
        lt_fieldcat-seltext_l = '메세지 유형 아이콘'.
      WHEN 'MSGV1'.                "메세지1
        lt_fieldcat-seltext_s =
        lt_fieldcat-reptext_ddic =
        lt_fieldcat-seltext_m =
        lt_fieldcat-seltext_l = '메세지1'.
      WHEN 'MSGV2'.                "메세지2
        lt_fieldcat-seltext_s =
        lt_fieldcat-reptext_ddic =
        lt_fieldcat-seltext_m =
        lt_fieldcat-seltext_l = '메세지2'.
      WHEN 'MSGV3'.                "메세지3
        lt_fieldcat-seltext_s =
        lt_fieldcat-reptext_ddic =
        lt_fieldcat-seltext_m =
        lt_fieldcat-seltext_l = '메세지3'.
      WHEN 'MSGV4'.                "메세지4
        lt_fieldcat-seltext_s =
        lt_fieldcat-reptext_ddic =
        lt_fieldcat-seltext_m =
        lt_fieldcat-seltext_l = '메세지4'.
    ENDCASE.

    MODIFY lt_fieldcat INDEX l_tabix.

    CLEAR:
      lt_fieldcat.
  ENDLOOP.

*--------------------------------*
* ALV Grid Title
*--------------------------------*
  CONCATENATE
    p_grid_title
    '   &건'
    INTO l_grid_title SEPARATED BY space.

  WRITE lines( lt_bdcmsg ) TO l_txt_lines LEFT-JUSTIFIED.
  REPLACE '&' IN l_grid_title WITH l_txt_lines
    IN CHARACTER MODE.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
*     I_BACKGROUND_ID       = 'ALV_BACKGROUND' " BACK GROUND 무늬
*     I_BUFFER_ACTIVE       = ' '
*     I_CALLBACK_PROGRAM    = L_REPID
*     I_CALLBACK_PF_STATUS_SET = L_CALLBACK_PF_STATUS_SET
*     I_CALLBACK_USER_COMMAND  = L_CALLBACK_USER_COMMAND
*     I_CALLBACK_TOP_OF_PAGE   = C_ALV_TOP_OF_PAGE
      i_structure_name      = c_struname
      i_grid_title          = l_grid_title
      is_layout             = ls_layout
      it_fieldcat           = lt_fieldcat[]
*     IT_EXCLUDING          = LT_EXCLUDING[]
*     IT_SORT               = IT_SORT
*     I_DEFAULT             = 'X'
      i_save                = 'A'
      is_variant            = ls_variant
*     IT_EVENTS             = IT_EVENTS
*     IT_EVENT_EXIT         = IT_EVENT_EXIT
*     IS_PRINT              = LS_PRINT
      i_screen_start_column = l_screen_start_column
      i_screen_start_line   = l_screen_start_line
      i_screen_end_column   = l_screen_end_column
      i_screen_end_line     = l_screen_end_line
    TABLES
      t_outtab              = lt_bdcmsg.

ENDFORM.                    " ALV_FC_DISPLAY_BDCMSG_LIST
